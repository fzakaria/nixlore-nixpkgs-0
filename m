From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fw-fanctrl: 1.0.4 -> 1.1.0
Date: Sun, 31 May 2026 12:11:46 +0000
Message-ID: <526318.patch.6cd287b32ff1@nixpkgs.nixlore.dev>
In-Reply-To: <526318@nixpkgs.nixlore.dev>
References: <526318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526318/commits/6cd287b32ff1445e562ef51d142d2a50e5c5fc11
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fw-fanctrl/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fw/fw-fanctrl/package.nix b/pkgs/by-name/fw/fw-fanctrl/package.nix
index 70ccfa338e7f..7e9cf8be7f52 100644
--- a/pkgs/by-name/fw/fw-fanctrl/package.nix
+++ b/pkgs/by-name/fw/fw-fanctrl/package.nix
@@ -1,20 +1,20 @@
 {
   lib,
   python3Packages,
-  fw-ectool,
+  framework-tool,
   fetchFromGitHub,
 }:
 
 python3Packages.buildPythonPackage rec {
   pname = "fw-fanctrl";
-  version = "1.0.4";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TamtamHero";
     repo = "fw-fanctrl";
     tag = "v${version}";
-    hash = "sha256-lwuBbyJnWUAXkKemhsdx73fAzO2QX2n81az074hGkzI=";
+    hash = "sha256-UFjKzCQ5QBw6t7LZ3d2Nk1G8WcsuuLkZkEkx0Sf6ndw=";
   };
 
   build-system = [ python3Packages.setuptools ];
@@ -31,10 +31,6 @@ python3Packages.buildPythonPackage rec {
   postInstall = ''
     mkdir -p $out/share/fw-fanctrl
     install -m 644 $src/src/fw_fanctrl/_resources/config.json $out/share/fw-fanctrl/config.json
-    install -m 755 $src/services/system-sleep/fw-fanctrl-suspend $out/share/fw-fanctrl/fw-fanctrl-suspend
-    patchShebangs --build $out/share/fw-fanctrl/fw-fanctrl-suspend
-    substituteInPlace $out/share/fw-fanctrl/fw-fanctrl-suspend \
-      --replace-fail '"%PYTHON_SCRIPT_INSTALLATION_PATH%"' $out/bin/fw-fanctrl
   '';
 
   meta = {
