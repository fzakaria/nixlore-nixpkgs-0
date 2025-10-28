From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.proton-vpn-local-agent: add wheel install and rapiteanu as maintainer
Date: Tue, 28 Oct 2025 22:13:16 +0000
Message-ID: <456599.patch.f9cee0c0439b@nixpkgs.nixlore.dev>
In-Reply-To: <456599@nixpkgs.nixlore.dev>
References: <456599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456599/commits/f9cee0c0439b7e21ce243152a709d658c4a959a6
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the wheel information with the package so other packages that depend on it to find it.
This commit adds myself as maintainer.
---
 .../proton-vpn-local-agent/default.nix        | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
index 6b3f56135673..293eb0171a32 100644
--- a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
@@ -5,6 +5,7 @@
   python,
   buildPythonPackage,
   cargo,
+  pypaInstallHook,
   rustPlatform,
 }:
 
@@ -36,6 +37,7 @@ buildPythonPackage rec {
   cargoBuildType = "release";
   nativeBuildInputs = [
     cargo
+    pypaInstallHook
     rustPlatform.cargoSetupHook
     rustPlatform.cargoBuildHook
   ];
@@ -45,14 +47,10 @@ buildPythonPackage rec {
     rustPlatform.cargoCheckHook
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    # manually install the python binding
-    mkdir -p $out/${python.sitePackages}/proton/vpn/
-    cp ./target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/libpython_proton_vpn_local_agent.so $out/${python.sitePackages}/proton/vpn/local_agent.so
-
-    runHook postInstall
+  postBuild = ''
+    ${python.interpreter} scripts/build_wheel.py
+    mkdir -p ./dist
+    cp ./target/*.whl ./dist
   '';
 
   pythonImportsCheck = [ "proton.vpn.local_agent" ];
@@ -62,6 +60,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/ProtonVPN/python-proton-vpn-local-agent";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ sebtm ];
+    maintainers = with lib.maintainers; [
+      sebtm
+      rapiteanu
+    ];
   };
 }
