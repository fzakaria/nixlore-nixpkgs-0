From: "Darcy Owens" <owens.darcy67@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fabricmanager: add preInstall and postInstall hooks
Date: Sat, 07 Feb 2026 06:25:20 +0000
Message-ID: <487858.patch.554e2e076720@nixpkgs.nixlore.dev>
In-Reply-To: <487858@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858/commits/554e2e076720ca52c5419e3a61546b8ec480dd2c
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
index 845f97cd721a..5a917d0e632f 100644
--- a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/{bin,share/nvidia-fabricmanager}
     for bin in nv{-fabricmanager,switch-audit};do
       ${patchelf}/bin/patchelf \
@@ -59,6 +61,8 @@ stdenv.mkDerivation rec {
       mv $d $out/.
     done
     patchShebangs $out/bin
+
+    runHook postInstall
   '';
 
   doCheck = true;
