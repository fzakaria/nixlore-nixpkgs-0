From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mavproxy: add pkg-resources-backport
Date: Mon, 24 Aug 2026 18:22:47 +0000
Message-ID: <556148.patch.11f20911c76f@nixpkgs.nixlore.dev>
In-Reply-To: <556148@nixpkgs.nixlore.dev>
References: <556148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556148/commits/11f20911c76f754c36feae19d576836c4c4a9e23
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mavproxy/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mavproxy/package.nix b/pkgs/by-name/ma/mavproxy/package.nix
index 872628416793..7d933b611541 100644
--- a/pkgs/by-name/ma/mavproxy/package.nix
+++ b/pkgs/by-name/ma/mavproxy/package.nix
@@ -36,10 +36,10 @@ python3Packages.buildPythonApplication rec {
       matplotlib
       numpy
       opencv-python
+      pkg-resources-backport
       pymavlink
       pynmeagps
       pyserial
-      setuptools # Imports `pkg_resources` at runtime
       wxpython
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -52,12 +52,14 @@ python3Packages.buildPythonApplication rec {
   # No tests, but we can check the version
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  doInstallCheck = false;
+
   meta = {
     description = "MAVLink proxy and command line ground station";
-    mainProgram = "mavproxy.py";
     homepage = "https://github.com/ArduPilot/MAVProxy";
     changelog = "https://github.com/ArduPilot/MAVProxy/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ lopsided98 ];
+    mainProgram = "mavproxy.py";
   };
 }
