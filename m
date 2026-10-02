From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cudaPackages.fabricmanager: ensure installation of fabricmanager startup script
Date: Fri, 02 Oct 2026 13:37:44 +0000
Message-ID: <569456.patch.95a8fdd12ab1@nixpkgs.nixlore.dev>
In-Reply-To: <569456@nixpkgs.nixlore.dev>
References: <569456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569456/commits/95a8fdd12ab148fc3cb95ddfd27cfe8c8dcf7622
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GLM-5.2 in Kilo-Code 7.6.2, VSCodium 1.26.04524
---
 pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
index d0cac9dee6ad..f8192cc146db 100644
--- a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
@@ -43,12 +43,19 @@ stdenv.mkDerivation rec {
         bin/$bin
     done
     mv bin/nv{-fabricmanager,switch-audit} $out/bin/.
+
+    # Install the start script used by the NixOS systemd service.
+    # FHS binary paths inside the script are patched in the NixOS module
+    # where the nvlsm package path is known.
+    install -Dm755 bin/nvidia-fabricmanager-start.sh $out/bin/nvidia-fabricmanager-start.sh
+
     for d in etc systemd share/nvidia;do
       mv $d $out/share/nvidia-fabricmanager/.
     done
     for d in include lib;do
       mv $d $out/.
     done
+
     patchShebangs $out/bin
 
     runHook postInstall
@@ -59,7 +66,10 @@ stdenv.mkDerivation rec {
     runHook preCheck
 
     for b in $out/bin/*;do
-      ${ldd} $b | grep -vqz "not found"
+      # Skip shell scripts — ldd only applies to ELF binaries
+      if file "$b" | grep -q ELF; then
+        ${ldd} $b | grep -vqz "not found"
+      fi
     done
 
     runHook postCheck
