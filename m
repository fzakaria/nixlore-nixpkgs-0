From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mavproxy: migrate to finalAttrs
Date: Mon, 24 Aug 2026 18:22:48 +0000
Message-ID: <556148.patch.b2b39c3e9b26@nixpkgs.nixlore.dev>
In-Reply-To: <556148@nixpkgs.nixlore.dev>
References: <556148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556148/commits/b2b39c3e9b26e32e882b40b011803fcbae77ecdf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mavproxy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mavproxy/package.nix b/pkgs/by-name/ma/mavproxy/package.nix
index 7d933b611541..a0bbdaaa40d6 100644
--- a/pkgs/by-name/ma/mavproxy/package.nix
+++ b/pkgs/by-name/ma/mavproxy/package.nix
@@ -7,7 +7,7 @@
   versionCheckHook,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "MAVProxy";
   version = "1.8.74";
   pyproject = true;
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "ArduPilot";
     repo = "MAVProxy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1/bp3vlCXt4Hg36zwMKSzPSxW7xlxpfx2o+2uQixdos=";
   };
 
@@ -57,9 +57,9 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "MAVLink proxy and command line ground station";
     homepage = "https://github.com/ArduPilot/MAVProxy";
-    changelog = "https://github.com/ArduPilot/MAVProxy/releases/tag/${src.tag}";
+    changelog = "https://github.com/ArduPilot/MAVProxy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ lopsided98 ];
     mainProgram = "mavproxy.py";
   };
-}
+})
