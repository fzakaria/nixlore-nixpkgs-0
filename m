From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.valkey: fix tests with valkey 9.2
Date: Fri, 04 Dec 2026 11:44:46 +0000
Message-ID: <597473.patch.b70068d65efc@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/b70068d65efc6d3151ba9548ff287ee1d1af7b5b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114446.Rft_hp4GqkQWt79grhwLJtIGwlm4Tg16LE9pjthi0-k@z>

(cherry picked from commit 4bce47f7819aacc851a7e3be0ff10ee54f1c4275)
---
 .../python-modules/valkey/default.nix         |  6 ++++
 .../valkey/valkey-9.2-module-load-error.patch | 34 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/valkey/valkey-9.2-module-load-error.patch

diff --git a/pkgs/development/python-modules/valkey/default.nix b/pkgs/development/python-modules/valkey/default.nix
index dcccacb7d569..f6d8696e32d0 100644
--- a/pkgs/development/python-modules/valkey/default.nix
+++ b/pkgs/development/python-modules/valkey/default.nix
@@ -54,6 +54,9 @@ buildPythonPackage rec {
       url = "https://github.com/valkey-io/valkey-py/commit/046c7fb9e8260c2d69d05141b1519903c4e40efe.patch";
       hash = "sha256-/yN1y0hbmBR6o6ab4h0qkn/qhU6jASOIeqWhxUi5w/I=";
     })
+    # valkey 9.2 compat, backport of
+    # https://github.com/valkey-io/valkey-py/commit/e87c922292a3d199ef6a2a1502a0607e14fe8b39
+    ./valkey-9.2-module-load-error.patch
   ];
 
   build-system = [ setuptools ];
@@ -101,6 +104,9 @@ buildPythonPackage rec {
     "test_cache_decode_response"
     # Expects another valkey instance on port 6380 *shrug*
     "test_psync"
+    # valkey 9.2 reports the stream length as lag for a group positioned
+    # before the first entry (valkey-io/valkey#4983), the test expects -6
+    "test_xgroup_create_entries_read"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     #  OSError: AF_UNIX path too long
diff --git a/pkgs/development/python-modules/valkey/valkey-9.2-module-load-error.patch b/pkgs/development/python-modules/valkey/valkey-9.2-module-load-error.patch
new file mode 100644
index 000000000000..021d2da9f724
--- /dev/null
+++ b/pkgs/development/python-modules/valkey/valkey-9.2-module-load-error.patch
@@ -0,0 +1,34 @@
+From e87c922292a3d199ef6a2a1502a0607e14fe8b39 Mon Sep 17 00:00:00 2001
+From: Matteo Centenaro <matteo.centenaro@aiven.io>
+Date: Tue, 13 Oct 2026 20:33:35 +0200
+Subject: [PATCH] Parse module load error for server version >= 9.2
+
+Signed-off-by: Matteo Centenaro <matteo.centenaro@aiven.io>
+
+Backported to 6.1.1 for nixpkgs: upstream reformatted the surrounding
+lines after this release, so the original commit does not apply.
+---
+ valkey/_parsers/base.py | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+--- a/valkey/_parsers/base.py
++++ b/valkey/_parsers/base.py
+@@ -27,6 +27,10 @@
+ from .socket import SERVER_CLOSED_CONNECTION_ERROR, SocketBuffer
+ 
+ MODULE_LOAD_ERROR = "Error loading the extension. " "Please check the server logs."
++MODULE_LOAD_ERROR_9_2 = (
++    "Error loading module: failed to open the module library. "
++    "Check the server logs for more info"
++)
+ NO_SUCH_MODULE_ERROR = "Error unloading module: no such module with that name"
+ MODULE_UNLOAD_NOT_POSSIBLE_ERROR = "Error unloading module: operation not " "possible."
+ MODULE_EXPORTS_DATA_TYPES_ERROR = (
+@@ -59,6 +63,7 @@
+             "wrong number of arguments "
+             "for 'AUTH' command": AuthenticationWrongNumberOfArgsError,
+             MODULE_LOAD_ERROR: ModuleError,
++            MODULE_LOAD_ERROR_9_2: ModuleError,
+             MODULE_EXPORTS_DATA_TYPES_ERROR: ModuleError,
+             NO_SUCH_MODULE_ERROR: ModuleError,
+             MODULE_UNLOAD_NOT_POSSIBLE_ERROR: ModuleError,
