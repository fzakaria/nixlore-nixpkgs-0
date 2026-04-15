From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.ax-platform: 1.2.3 -> 1.2.4
Date: Wed, 15 Apr 2026 20:58:41 +0000
Message-ID: <510416.patch.5c7cc26854bc@nixpkgs.nixlore.dev>
In-Reply-To: <510416@nixpkgs.nixlore.dev>
References: <510416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510416/commits/5c7cc26854bcf24b7478f0c02747473b0faf3d0e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/ax/compare/1.2.3...1.2.4

Changelog: https://github.com/facebook/Ax/releases/tag/1.2.4
---
 pkgs/development/python-modules/ax-platform/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index 1ef78166571c..42022b15ebe9 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ax-platform";
-  version = "1.2.3";
+  version = "1.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "ax";
     tag = finalAttrs.version;
-    hash = "sha256-zIK3D7QSkfzAxySumdxsA3tiPWYbP9E6SS21837H4ZY=";
+    hash = "sha256-ZeYoLOPF2D1bk89V5/WO/v0UCtDisbAOOL/Su9sB2Fg=";
   };
 
   env.ALLOW_BOTORCH_LATEST = "1";
@@ -120,8 +120,8 @@ buildPythonPackage (finalAttrs: {
     # broken with sqlalchemy 2
     "test_sql_storage"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # flaky on x86
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+    # flaky
     "test_gen_with_expanded_parameter_space"
   ];
 
