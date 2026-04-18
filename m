From: "Stanislav Asunkin" <1353637+stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua51Packages.libluv: cross-test with lua51Packages.luv
Date: Sat, 18 Apr 2026 08:26:39 +0000
Message-ID: <511103.patch.642a04a66907@nixpkgs.nixlore.dev>
In-Reply-To: <511103@nixpkgs.nixlore.dev>
References: <511103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511103/commits/642a04a669070e066c3f2cd583f3af1758c82ec9
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update bot creates PRs for `lua51Packages.libluv` even though the main
package is luv. This commit adds luv to libluv's tests to ensure that
both are tested during automatic updates.
---
 pkgs/development/lua-modules/luv/default.nix | 29 ++++++++++++--------
 pkgs/development/lua-modules/luv/lib.nix     |  5 ++++
 2 files changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/lua-modules/luv/default.nix b/pkgs/development/lua-modules/luv/default.nix
index 301ecc936a78..674380893251 100644
--- a/pkgs/development/lua-modules/luv/default.nix
+++ b/pkgs/development/lua-modules/luv/default.nix
@@ -68,18 +68,23 @@ buildLuarocksPackage rec {
   disabled = luaOlder "5.1";
 
   passthru = {
-    tests.test =
-      runCommand "luv-${version}-test"
-        {
-          nativeBuildInputs = [ (lua.withPackages (ps: [ ps.luv ])) ];
-        }
-        ''
-          lua <<EOF
-          local uv = require("luv")
-          assert(uv.fs_mkdir(assert(uv.os_getenv("out")), 493))
-          print(uv.version_string())
-          EOF
-        '';
+    tests = {
+      test =
+        runCommand "luv-${version}-test"
+          {
+            nativeBuildInputs = [ (lua.withPackages (ps: [ ps.luv ])) ];
+          }
+          ''
+            lua <<EOF
+            local uv = require("luv")
+            assert(uv.fs_mkdir(assert(uv.os_getenv("out")), 493))
+            print(uv.version_string())
+            EOF
+          '';
+
+      # Test libluv too
+      inherit (lua.pkgs) libluv;
+    };
 
     updateScript = nix-update-script { };
   };
diff --git a/pkgs/development/lua-modules/luv/lib.nix b/pkgs/development/lua-modules/luv/lib.nix
index e1d0791ffe7c..d13961b8259e 100644
--- a/pkgs/development/lua-modules/luv/lib.nix
+++ b/pkgs/development/lua-modules/luv/lib.nix
@@ -34,4 +34,9 @@ stdenv.mkDerivation {
     cmake
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+
+  passthru.tests = {
+    # Test luv too
+    luv = lua.pkgs.luv.passthru.tests.test;
+  };
 }
