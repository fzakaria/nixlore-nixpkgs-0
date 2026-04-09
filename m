From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rfc3161-client: migrate to finalAttrs
Date: Thu, 09 Apr 2026 14:50:40 +0000
Message-ID: <508343.patch.5defe9e445f1@nixpkgs.nixlore.dev>
In-Reply-To: <508343@nixpkgs.nixlore.dev>
References: <508343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508343/commits/5defe9e445f179e8283a08cc84828a078502223f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rfc3161-client/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/rfc3161-client/default.nix b/pkgs/development/python-modules/rfc3161-client/default.nix
index 3d567f11904d..9d8dfdc33826 100644
--- a/pkgs/development/python-modules/rfc3161-client/default.nix
+++ b/pkgs/development/python-modules/rfc3161-client/default.nix
@@ -9,7 +9,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rfc3161-client";
   version = "1.0.6";
   pyproject = true;
@@ -17,12 +17,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "trailofbits";
     repo = "rfc3161-client";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8OjohrHqUgsKXRZ28Au6Un6Wlzh81XVSQosoQC2f+Fs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src pname;
+    inherit (finalAttrs) src pname;
     hash = "sha256-jQsogV+qR0jAkHz/Slg9oBO/f96osU8YcjuaX4ZJQTk=";
   };
 
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
-    changelog = "https://github.com/trailofbits/rfc3161-client/releases/tag/v${version}";
+    changelog = "https://github.com/trailofbits/rfc3161-client/releases/tag/${finalAttrs.src.tag}";
     description = "Opinionated Python RFC3161 Client";
   };
-}
+})
