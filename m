From: "comonad" <comonad@a-stable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat: fix unconditional notification action
Date: Mon, 02 Nov 2026 02:24:26 +0000
Message-ID: <582052.patch.4f7bcc3c293e@nixpkgs.nixlore.dev>
In-Reply-To: <582052@nixpkgs.nixlore.dev>
References: <582052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582052/commits/4f7bcc3c293e53f0920228a79ce7fcc88713113e
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WeChat's bundled Qt handles notification action signals
without checking whether their IDs belong to WeChat.
Clicking another application's notification can therefore
trigger WeChat's notification handler.

This issue is also reported at https://aur.archlinux.org/packages/wechat-bin

Assisted-by: Pi (OpenAI GPT 6 Astra)
---
 pkgs/by-name/we/wechat/linux.nix              |  10 +-
 .../we/wechat/notification-fix/default.nix    |  46 +++++
 .../notification-fix/notification-fix.c       | 177 ++++++++++++++++++
 .../by-name/we/wechat/notification-fix/test.c | 145 ++++++++++++++
 pkgs/by-name/we/wechat/package.nix            |   1 +
 5 files changed, 377 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/we/wechat/notification-fix/default.nix
 create mode 100644 pkgs/by-name/we/wechat/notification-fix/notification-fix.c
 create mode 100644 pkgs/by-name/we/wechat/notification-fix/test.c

diff --git a/pkgs/by-name/we/wechat/linux.nix b/pkgs/by-name/we/wechat/linux.nix
index 5901879f0e12..1a3a51331f8c 100644
--- a/pkgs/by-name/we/wechat/linux.nix
+++ b/pkgs/by-name/we/wechat/linux.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   stdenv,
   stdenvNoCC,
   fetchurl,
@@ -53,6 +54,9 @@
   meta,
   ...
 }:
+let
+  notificationFix = callPackage ./notification-fix { };
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   inherit pname;
   inherit (finalAttrs.passthru.source) version;
@@ -163,7 +167,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     makeShellWrapper "$out/opt/wechat/wechat" "$out/bin/wechat" \
       "''${gappsWrapperArgs[@]}" \
-      --prefix LD_PRELOAD : "${lib.getLib libredirect}/lib/libredirect.so" \
+      --prefix LD_PRELOAD : "${notificationFix}/lib/libwechat-notification-fix.so:${lib.getLib libredirect}/lib/libredirect.so" \
       --prefix NIX_REDIRECTS : "/usr/bin/lsblk=${lib.getExe' util-linuxMinimal "lsblk"}" \
       --set XKB_CONFIG_ROOT "${xkeyboard-config}/share/X11/xkb" \
       --set XLOCALEDIR "${libx11}/share/X11/locale" \
@@ -213,7 +217,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       '
   '';
 
-  passthru = passthru finalAttrs;
+  passthru = passthru finalAttrs // {
+    inherit notificationFix;
+  };
 
   meta = meta finalAttrs;
 })
diff --git a/pkgs/by-name/we/wechat/notification-fix/default.nix b/pkgs/by-name/we/wechat/notification-fix/default.nix
new file mode 100644
index 000000000000..3d94efd42931
--- /dev/null
+++ b/pkgs/by-name/we/wechat/notification-fix/default.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  dbus,
+  pkg-config,
+}:
+stdenv.mkDerivation {
+  pname = "wechat-notification-fix";
+  version = "1";
+  src = ./.;
+  strictDeps = true;
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ dbus ];
+  nativeCheckInputs = [ dbus ];
+
+  dontConfigure = true;
+  buildPhase = ''
+    runHook preBuild
+
+    $CC -Wall -Wextra -Werror -fPIC -shared notification-fix.c \
+      $(pkg-config --cflags --libs dbus-1) -ldl -pthread -o libwechat-notification-fix.so
+
+    runHook postBuild
+  '';
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  checkPhase = ''
+    runHook preCheck
+
+    $CC -Wall -Wextra -Werror test.c $(pkg-config --cflags --libs dbus-1) \
+      -ldl -pthread -o test-notifications
+    dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf -- \
+      env LD_PRELOAD=$PWD/libwechat-notification-fix.so ./test-notifications
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 libwechat-notification-fix.so "$out/lib/libwechat-notification-fix.so"
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/we/wechat/notification-fix/notification-fix.c b/pkgs/by-name/we/wechat/notification-fix/notification-fix.c
new file mode 100644
index 000000000000..c53c54e9dcf1
--- /dev/null
+++ b/pkgs/by-name/we/wechat/notification-fix/notification-fix.c
@@ -0,0 +1,177 @@
+/* WeChat's bundled Qt handles notification actions without checking their ID.
+ * Keep the host bus (needed for its tray), but consume foreign notification
+ * signals before Qt's filters see them. All state belongs to one connection.
+ */
+#define _GNU_SOURCE
+#include <dbus/dbus.h>
+#include <dlfcn.h>
+#include <pthread.h>
+#include <stdlib.h>
+#include <string.h>
+
+#define SERVICE "org.freedesktop.Notifications"
+#define PATH "/org/freedesktop/Notifications"
+struct entry { dbus_uint32_t value; struct entry *next; };
+struct state { struct entry *owned; pthread_mutex_t lock; };
+static dbus_int32_t slot = -1;
+static dbus_int32_t pending_slot = -1;
+static pthread_once_t once = PTHREAD_ONCE_INIT;
+static pthread_mutex_t init_lock = PTHREAD_MUTEX_INITIALIZER;
+
+static void insert(struct entry **list, dbus_uint32_t value)
+{
+    for (struct entry *p = *list; p; p = p->next)
+        if (p->value == value) return;
+    struct entry *p = malloc(sizeof(*p));
+    if (!p) abort();
+    *p = (struct entry){ value, *list };
+    *list = p;
+}
+static int contains(struct entry *list, dbus_uint32_t value)
+{
+    for (; list; list = list->next) if (list->value == value) return 1;
+    return 0;
+}
+static int erase(struct entry **list, dbus_uint32_t value)
+{
+    for (; *list; list = &(*list)->next) {
+        if ((*list)->value == value) {
+            struct entry *p = *list;
+            *list = p->next;
+            free(p);
+            return 1;
+        }
+    }
+    return 0;
+}
+static void clear(struct entry **list)
+{
+    while (*list) erase(list, (*list)->value);
+}
+static int notify(DBusMessage *m)
+{
+    return dbus_message_is_method_call(m, SERVICE, "Notify") &&
+        dbus_message_has_destination(m, SERVICE) && dbus_message_has_path(m, PATH);
+}
+static void remember(struct state *s, DBusMessage *m)
+{
+    dbus_uint32_t id;
+    if (m && dbus_message_get_type(m) == DBUS_MESSAGE_TYPE_METHOD_RETURN &&
+        dbus_message_get_args(m, NULL, DBUS_TYPE_UINT32, &id, DBUS_TYPE_INVALID))
+        insert(&s->owned, id);
+}
+static DBusHandlerResult filter(DBusConnection *c, DBusMessage *m, void *data)
+{
+    (void)c;
+    struct state *s = data;
+    DBusHandlerResult result = DBUS_HANDLER_RESULT_NOT_YET_HANDLED;
+    pthread_mutex_lock(&s->lock);
+    if (dbus_message_is_signal(m, DBUS_INTERFACE_DBUS, "NameOwnerChanged")) {
+        const char *name, *old_owner, *new_owner;
+        if (dbus_message_get_args(m, NULL, DBUS_TYPE_STRING, &name,
+                DBUS_TYPE_STRING, &old_owner, DBUS_TYPE_STRING, &new_owner,
+                DBUS_TYPE_INVALID) && !strcmp(name, SERVICE)) {
+            clear(&s->owned);
+        }
+    }
+    if (dbus_message_has_path(m, PATH) &&
+        (dbus_message_is_signal(m, SERVICE, "ActionInvoked") ||
+         dbus_message_is_signal(m, SERVICE, "ActivationToken") ||
+         dbus_message_is_signal(m, SERVICE, "NotificationClosed"))) {
+        DBusMessageIter it;
+        dbus_uint32_t id = 0;
+        if (dbus_message_iter_init(m, &it) &&
+            dbus_message_iter_get_arg_type(&it) == DBUS_TYPE_UINT32)
+            dbus_message_iter_get_basic(&it, &id);
+        if (!id || !contains(s->owned, id)) result = DBUS_HANDLER_RESULT_HANDLED;
+        if (dbus_message_has_member(m, "NotificationClosed")) erase(&s->owned, id);
+    }
+    pthread_mutex_unlock(&s->lock);
+    return result;
+}
+static void destroy(void *data)
+{
+    struct state *s = data;
+    clear(&s->owned);
+    pthread_mutex_destroy(&s->lock);
+    free(s);
+}
+static void allocate_slot(void)
+{
+    if (!dbus_connection_allocate_data_slot(&slot)) abort();
+    if (!dbus_pending_call_allocate_data_slot(&pending_slot)) abort();
+}
+static struct state *state_for(DBusConnection *c)
+{
+    pthread_once(&once, allocate_slot);
+    pthread_mutex_lock(&init_lock);
+    struct state *s = dbus_connection_get_data(c, slot);
+    if (!s) {
+        s = calloc(1, sizeof(*s));
+        if (!s) abort();
+        pthread_mutex_init(&s->lock, NULL);
+        dbus_bool_t (*add)(DBusConnection *, DBusHandleMessageFunction, void *, DBusFreeFunction);
+        *(void **)(&add) = dlsym(RTLD_NEXT, "dbus_connection_add_filter");
+        if (!add || !add(c, filter, s, NULL) ||
+            !dbus_connection_set_data(c, slot, s, destroy)) abort();
+        /* Drop stale IDs if the notification daemon restarts. */
+        dbus_bus_add_match(c, "type='signal',sender='org.freedesktop.DBus',"
+            "interface='org.freedesktop.DBus',member='NameOwnerChanged',"
+            "arg0='org.freedesktop.Notifications'", NULL);
+    }
+    pthread_mutex_unlock(&init_lock);
+    return s;
+}
+dbus_bool_t dbus_connection_add_filter(DBusConnection *c,
+    DBusHandleMessageFunction fn, void *data, DBusFreeFunction free_fn)
+{
+    state_for(c);
+    dbus_bool_t (*real)(DBusConnection *, DBusHandleMessageFunction, void *, DBusFreeFunction);
+    *(void **)(&real) = dlsym(RTLD_NEXT, "dbus_connection_add_filter");
+    return real(c, fn, data, free_fn);
+}
+dbus_bool_t dbus_connection_send_with_reply(DBusConnection *c, DBusMessage *m,
+    DBusPendingCall **pending, int timeout)
+{
+    dbus_bool_t (*real)(DBusConnection *, DBusMessage *, DBusPendingCall **, int);
+    *(void **)(&real) = dlsym(RTLD_NEXT, "dbus_connection_send_with_reply");
+    if (!notify(m)) return real(c, m, pending, timeout);
+    state_for(c);
+    dbus_bool_t ok = real(c, m, pending, timeout);
+    if (ok && pending && *pending) {
+        if (!dbus_pending_call_set_data(*pending, pending_slot,
+                dbus_connection_ref(c), (DBusFreeFunction)dbus_connection_unref)) abort();
+    }
+    return ok;
+}
+DBusMessage *dbus_pending_call_steal_reply(DBusPendingCall *pending)
+{
+    /* libdbus delivers pending replies before message filters. Qt takes the
+     * reply in its pending-call callback, before dispatching later signals. */
+    DBusMessage *(*real)(DBusPendingCall *);
+    *(void **)(&real) = dlsym(RTLD_NEXT, "dbus_pending_call_steal_reply");
+    DBusMessage *reply = real(pending);
+    pthread_once(&once, allocate_slot);
+    DBusConnection *c = dbus_pending_call_get_data(pending, pending_slot);
+    if (c) {
+        struct state *s = state_for(c);
+        pthread_mutex_lock(&s->lock);
+        remember(s, reply);
+        pthread_mutex_unlock(&s->lock);
+    }
+    return reply;
+}
+DBusMessage *dbus_connection_send_with_reply_and_block(DBusConnection *c,
+    DBusMessage *m, int timeout, DBusError *error)
+{
+    DBusMessage *(*real)(DBusConnection *, DBusMessage *, int, DBusError *);
+    *(void **)(&real) = dlsym(RTLD_NEXT, "dbus_connection_send_with_reply_and_block");
+    DBusMessage *reply = real(c, m, timeout, error);
+    if (notify(m)) {
+        struct state *s = state_for(c);
+        pthread_mutex_lock(&s->lock);
+        remember(s, reply);
+        pthread_mutex_unlock(&s->lock);
+    }
+    return reply;
+}
diff --git a/pkgs/by-name/we/wechat/notification-fix/test.c b/pkgs/by-name/we/wechat/notification-fix/test.c
new file mode 100644
index 000000000000..83d07c39161a
--- /dev/null
+++ b/pkgs/by-name/we/wechat/notification-fix/test.c
@@ -0,0 +1,145 @@
+#include <dbus/dbus.h>
+#include <assert.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/wait.h>
+#include <signal.h>
+
+#define SERVICE "org.freedesktop.Notifications"
+#define PATH "/org/freedesktop/Notifications"
+static unsigned seen;
+static DBusHandlerResult observe(DBusConnection *c, DBusMessage *m, void *data)
+{
+    (void)c; (void)data;
+    if (dbus_message_has_interface(m, SERVICE) &&
+        dbus_message_get_type(m) == DBUS_MESSAGE_TYPE_SIGNAL) seen++;
+    return DBUS_HANDLER_RESULT_NOT_YET_HANDLED;
+}
+static DBusMessage *call(const char *member)
+{
+    DBusMessage *m = dbus_message_new_method_call(SERVICE, PATH, SERVICE, member);
+    assert(m);
+    return m;
+}
+static void service(int ready)
+{
+    DBusConnection *c = dbus_bus_get_private(DBUS_BUS_SESSION, NULL);
+    assert(c);
+    assert(dbus_bus_request_name(c, SERVICE, 0, NULL) == DBUS_REQUEST_NAME_REPLY_PRIMARY_OWNER);
+    assert(write(ready, "!", 1) == 1);
+    close(ready);
+    for (;;) {
+        dbus_connection_read_write(c, 100);
+        DBusMessage *m = dbus_connection_pop_message(c);
+        if (!m) continue;
+        if (dbus_message_get_type(m) == DBUS_MESSAGE_TYPE_METHOD_CALL) {
+            DBusMessage *reply = dbus_message_new_method_return(m);
+            if (dbus_message_has_member(m, "Notify")) {
+                dbus_uint32_t id = 42;
+                dbus_message_append_args(reply, DBUS_TYPE_UINT32, &id, DBUS_TYPE_INVALID);
+            } else if (dbus_message_has_member(m, "Restart")) {
+                assert(dbus_bus_release_name(c, SERVICE, NULL) == DBUS_RELEASE_NAME_REPLY_RELEASED);
+                assert(dbus_bus_request_name(c, SERVICE, 0, NULL) == DBUS_REQUEST_NAME_REPLY_PRIMARY_OWNER);
+            } else if (dbus_message_has_member(m, "Emit")) {
+                dbus_uint32_t id;
+                const char *member;
+                assert(dbus_message_get_args(m, NULL, DBUS_TYPE_UINT32, &id,
+                    DBUS_TYPE_STRING, &member, DBUS_TYPE_INVALID));
+                DBusMessage *s = dbus_message_new_signal(PATH, SERVICE, member);
+                dbus_message_append_args(s, DBUS_TYPE_UINT32, &id, DBUS_TYPE_INVALID);
+                if (!strcmp(member, "NotificationClosed")) {
+                    dbus_uint32_t reason = 2;
+                    dbus_message_append_args(s, DBUS_TYPE_UINT32, &reason, DBUS_TYPE_INVALID);
+                } else {
+                    const char *action = "default";
+                    dbus_message_append_args(s, DBUS_TYPE_STRING, &action, DBUS_TYPE_INVALID);
+                }
+                dbus_connection_send(c, s, NULL);
+                dbus_message_unref(s);
+            }
+            dbus_connection_send(c, reply, NULL);
+            dbus_connection_flush(c);
+            dbus_message_unref(reply);
+        }
+        dbus_message_unref(m);
+    }
+}
+static void emit(DBusConnection *c, dbus_uint32_t id, const char *member, unsigned expected)
+{
+    DBusMessage *m = call("Emit");
+    dbus_message_append_args(m, DBUS_TYPE_UINT32, &id, DBUS_TYPE_STRING, &member, DBUS_TYPE_INVALID);
+    DBusMessage *reply = dbus_connection_send_with_reply_and_block(c, m, 2000, NULL);
+    assert(reply);
+    dbus_message_unref(reply);
+    dbus_message_unref(m);
+    /* Emit sends the signal before its reply, so it is already queued. */
+    while (dbus_connection_get_dispatch_status(c) == DBUS_DISPATCH_DATA_REMAINS)
+        dbus_connection_dispatch(c);
+    if (seen != expected)
+        fprintf(stderr, "%s(%u): saw %u signals, expected %u\n", member, id, seen, expected);
+    assert(seen == expected);
+}
+int main(void)
+{
+    int ready[2];
+    assert(pipe(ready) == 0);
+    pid_t child = fork();
+    assert(child >= 0);
+    if (!child) { close(ready[0]); service(ready[1]); return 0; }
+    close(ready[1]);
+    char byte;
+    assert(read(ready[0], &byte, 1) == 1);
+    close(ready[0]);
+    DBusConnection *c = dbus_bus_get_private(DBUS_BUS_SESSION, NULL);
+    assert(c);
+    assert(dbus_connection_add_filter(c, observe, NULL, NULL));
+    dbus_bus_add_match(c, "type='signal',interface='org.freedesktop.Notifications'", NULL);
+    emit(c, 7, "ActionInvoked", 0); /* Even before WeChat's first notification. */
+    DBusMessage *m = call("Notify");
+    DBusMessage *reply = dbus_connection_send_with_reply_and_block(c, m, 2000, NULL);
+    assert(reply);
+    dbus_message_unref(reply);
+    dbus_message_unref(m);
+    emit(c, 7, "ActionInvoked", 0);
+    emit(c, 7, "ActivationToken", 0);
+    emit(c, 42, "ActivationToken", 1);
+    emit(c, 42, "ActionInvoked", 2);
+    emit(c, 7, "NotificationClosed", 2);
+    emit(c, 42, "NotificationClosed", 3);
+    emit(c, 42, "ActionInvoked", 3); /* Closed/reused IDs are no longer ours. */
+    m = call("Notify");
+    DBusPendingCall *pending = NULL;
+    assert(dbus_connection_send_with_reply(c, m, &pending, 2000) && pending);
+    dbus_connection_flush(c);
+    /* Exercise dispatch of asynchronous replies, as used by Qt. */
+    while (!dbus_pending_call_get_completed(pending))
+        dbus_connection_read_write_dispatch(c, 2000);
+    reply = dbus_pending_call_steal_reply(pending);
+    assert(reply);
+    dbus_message_unref(reply);
+    dbus_pending_call_unref(pending);
+    dbus_message_unref(m);
+    emit(c, 42, "ActionInvoked", 4);
+    DBusConnection *other = dbus_bus_get_private(DBUS_BUS_SESSION, NULL);
+    assert(other);
+    assert(dbus_connection_add_filter(other, observe, NULL, NULL));
+    dbus_bus_add_match(other, "type='signal',interface='org.freedesktop.Notifications'", NULL);
+    emit(other, 42, "ActionInvoked", 4); /* IDs do not cross connections. */
+    dbus_connection_close(other);
+    dbus_connection_unref(other);
+    /* The broadcast to 'other' is also queued on c, where ID 42 is owned. */
+    emit(c, 7, "Unrelated", 6); /* Other signals are unaffected. */
+    m = call("Restart");
+    reply = dbus_connection_send_with_reply_and_block(c, m, 2000, NULL);
+    assert(reply);
+    dbus_message_unref(reply);
+    dbus_message_unref(m);
+    emit(c, 42, "ActionInvoked", 6); /* A new daemon may reuse old IDs. */
+    dbus_connection_close(c);
+    dbus_connection_unref(c);
+    kill(child, SIGTERM);
+    waitpid(child, NULL, 0);
+    puts("notification action isolation: OK");
+    return 0;
+}
diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index fa849672f35f..36ee31c61cbf 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   stdenv,
   stdenvNoCC,
   fetchurl,
