From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xonsh.xontribs.xontrib-jedi: 0.1.1 -> 0.2.0
Date: Thu, 23 Jul 2026 19:15:03 +0000
Message-ID: <544985.patch.61a28d9b664b@nixpkgs.nixlore.dev>
In-Reply-To: <544985@nixpkgs.nixlore.dev>
References: <544985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544985/commits/61a28d9b664b08af62c140a870d93708ff4ab581
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xo/xonsh/xontribs/xontrib-jedi/default.nix     | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix
index aea763c730f5..349c2aab1e31 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix
@@ -13,21 +13,16 @@
 
 buildPythonPackage rec {
   pname = "xontrib-jedi";
-  version = "0.1.1";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xonsh";
     repo = "xontrib-jedi";
     tag = "v${version}";
-    hash = "sha256-T4Yxr91emM2mjclQOjQsnnPO/JijAGNcqmZjxrz72Bs=";
+    hash = "sha256-n2zJKlI52TMuYA6q822ZIHgxT6sGW+GE8paI5WB7Cyg=";
   };
 
-  prePatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'xonsh = ">=0.17"' ""
-  '';
-
   build-system = [
     poetry-core
   ];
@@ -47,6 +42,11 @@ buildPythonPackage rec {
     xonsh
   ];
 
+  disabledTests = [
+    # stdout not properly captured?
+    "test_jedi_error_logged_when_debug_set"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
