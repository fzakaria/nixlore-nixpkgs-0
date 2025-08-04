From: "pcboy" <david.hagege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscar: add passthru.updateScript
Date: Mon, 04 Aug 2025 03:51:39 +0000
Message-ID: <430817.patch.135174108c49@nixpkgs.nixlore.dev>
In-Reply-To: <430817@nixpkgs.nixlore.dev>
References: <430817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430817/commits/135174108c4981d777442a05334e2a918e9cd430
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscar/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/os/oscar/package.nix b/pkgs/by-name/os/oscar/package.nix
index 566a14cce6bb..13809dfad369 100644
--- a/pkgs/by-name/os/oscar/package.nix
+++ b/pkgs/by-name/os/oscar/package.nix
@@ -4,6 +4,7 @@
   qt5,
   fetchFromGitLab,
   libGLU,
+  nix-update-script,
 }:
 stdenv.mkDerivation rec {
   pname = "oscar";
@@ -50,6 +51,13 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
+  };
+
   meta = with lib; {
     homepage = "https://www.sleepfiles.com/OSCAR/";
     description = "Software for reviewing and exploring data produced by CPAP and related machines used in the treatment of sleep apnea";
