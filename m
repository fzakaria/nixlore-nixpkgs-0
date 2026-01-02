From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcabber: fix compilation with GCC15 by correcting function prototypes
Date: Fri, 02 Jan 2026 21:54:45 +0000
Message-ID: <476382.patch.0815f32bcf4d@nixpkgs.nixlore.dev>
In-Reply-To: <476382@nixpkgs.nixlore.dev>
References: <476382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476382/commits/0815f32bcf4de897f96cae13e716e58564c20f3d
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ing-arguments-to-function-prototypes.patch | 44 +++++++++++++++++++
 pkgs/by-name/mc/mcabber/package.nix           |  1 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcabber/add-missing-arguments-to-function-prototypes.patch

diff --git a/pkgs/by-name/mc/mcabber/add-missing-arguments-to-function-prototypes.patch b/pkgs/by-name/mc/mcabber/add-missing-arguments-to-function-prototypes.patch
new file mode 100644
index 000000000000..d39e4a807d9b
--- /dev/null
+++ b/pkgs/by-name/mc/mcabber/add-missing-arguments-to-function-prototypes.patch
@@ -0,0 +1,44 @@
+GCC 15 uses C23 by default which is stricter about function prototypes.
+
+diff -r -U3 mcabber-1.1.2.orig/mcabber/screen.c mcabber-1.1.2/mcabber/screen.c
+--- mcabber-1.1.2.orig/mcabber/screen.c	2026-01-02 22:48:11.169262178 +0100
++++ mcabber-1.1.2/mcabber/screen.c	2026-01-02 22:51:01.428023634 +0100
+@@ -90,7 +90,7 @@
+                            const gchar *message, gpointer user_data);
+ 
+ #ifdef XEP0085
+-static gboolean scr_chatstates_timeout();
++static gboolean scr_chatstates_timeout(gpointer user_data);
+ #endif
+ 
+ #if defined(WITH_ENCHANT) || defined(WITH_ASPELL)
+@@ -2485,7 +2485,7 @@
+ }
+ 
+ #ifdef XEP0085
+-static gboolean scr_chatstates_timeout(void)
++static gboolean scr_chatstates_timeout(gpointer user_data)
+ {
+   time_t now;
+   time(&now);
+diff -r -U3 mcabber-1.1.2.orig/mcabber/xmpp.c mcabber-1.1.2/mcabber/xmpp.c
+--- mcabber-1.1.2.orig/mcabber/xmpp.c	2026-01-02 22:48:11.166975512 +0100
++++ mcabber-1.1.2/mcabber/xmpp.c	2026-01-02 22:52:30.355029495 +0100
+@@ -50,7 +50,7 @@
+ static guint AutoConnection;
+ 
+ inline void update_last_use(void);
+-inline gboolean xmpp_reconnect();
++inline gboolean xmpp_reconnect(gpointer user_data);
+ 
+ enum imstatus mystatus = offline;
+ static enum imstatus mywantedstatus = available;
+@@ -781,7 +781,7 @@
+     scr_LogPrint(LPRINT_LOGNORM, "Authentication failed");
+ }
+ 
+-gboolean xmpp_reconnect()
++gboolean xmpp_reconnect(gpointer user_data)
+ {
+   if (!lconnection)
+     xmpp_connect();
diff --git a/pkgs/by-name/mc/mcabber/package.nix b/pkgs/by-name/mc/mcabber/package.nix
index 72b0e5ca2a8b..3d33be3e2deb 100644
--- a/pkgs/by-name/mc/mcabber/package.nix
+++ b/pkgs/by-name/mc/mcabber/package.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
       sha256 = "01bc23z0mva9l9jv587sq2r9w3diachgkmb9ad99hlzgj02fmq4v";
       stripLen = 1;
     })
+    ./add-missing-arguments-to-function-prototypes.patch
   ];
 
   nativeBuildInputs = [ pkg-config ];
