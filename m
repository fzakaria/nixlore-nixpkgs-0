From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] funkwhale: fix runtime errors
Date: Tue, 21 Apr 2026 10:18:04 +0000
Message-ID: <512046.patch.4433a946c3da@nixpkgs.nixlore.dev>
In-Reply-To: <512046@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046/commits/4433a946c3da7a239b968918429c1603f02bbfca
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fu/funkwhale/celery-python314-compat.patch    |  8 ++++++++
 .../fu/funkwhale/channels-redis-timeout.patch     | 15 +++++++++++++++
 pkgs/by-name/fu/funkwhale/package.nix             | 10 ++++++++++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/fu/funkwhale/celery-python314-compat.patch
 create mode 100644 pkgs/by-name/fu/funkwhale/channels-redis-timeout.patch

diff --git a/pkgs/by-name/fu/funkwhale/celery-python314-compat.patch b/pkgs/by-name/fu/funkwhale/celery-python314-compat.patch
new file mode 100644
index 000000000000..6155633901ee
--- /dev/null
+++ b/pkgs/by-name/fu/funkwhale/celery-python314-compat.patch
@@ -0,0 +1,8 @@
+--- a/funkwhale_api/taskapp/celery.py
++++ b/funkwhale_api/taskapp/celery.py
+@@ -53,4 +53,5 @@ def require_instance(model_or_qs, parameter_name, id_kwarg_name=None, allow_null=False):
+             kwargs[parameter_name] = instance
+             return function(*args, **kwargs)
+ 
++        del inner.__wrapped__
+         return inner
diff --git a/pkgs/by-name/fu/funkwhale/channels-redis-timeout.patch b/pkgs/by-name/fu/funkwhale/channels-redis-timeout.patch
new file mode 100644
index 000000000000..32e41c38be58
--- /dev/null
+++ b/pkgs/by-name/fu/funkwhale/channels-redis-timeout.patch
@@ -0,0 +1,15 @@
+--- a/config/settings/common.py
++++ b/config/settings/common.py
+@@ -874,7 +874,12 @@ CACHES = {
+ CHANNEL_LAYERS = {
+     "default": {
+         "BACKEND": "channels_redis.core.RedisChannelLayer",
+-        "CONFIG": {"hosts": [CACHES["default"]["LOCATION"]]},
++        "CONFIG": {
++            "hosts": [{
++                "address": CACHES["default"]["LOCATION"],
++                "socket_timeout": None,
++            }],
++        },
+     }
+ }
diff --git a/pkgs/by-name/fu/funkwhale/package.nix b/pkgs/by-name/fu/funkwhale/package.nix
index d56068ac1d5b..5a84f311696b 100644
--- a/pkgs/by-name/fu/funkwhale/package.nix
+++ b/pkgs/by-name/fu/funkwhale/package.nix
@@ -39,6 +39,16 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # Fix compatibility with django-allauth >= 65.18 where filter_users_by_username
     # was moved from allauth.account.auth_backends to allauth.account.internal.userkit.
     ./django-allauth-compat.patch
+
+    # Fix Celery task argument validation on Python 3.14 / Celery >= 5.5.
+    # Celery unwraps __wrapped__ when checking arguments, causing @require_instance
+    # to reject keyword arguments like upload_id.
+    ./celery-python314-compat.patch
+
+    # Disable socket_timeout in channels_redis host configuration.
+    # redis-py >= 8.0 defaults socket_timeout to 5s, clashing with channels_redis's
+    # 5s brpop timeout and causing WebSocket TimeoutErrors on idle activity streams.
+    ./channels-redis-timeout.patch
   ];
 
   build-system = with python3.pkgs; [
