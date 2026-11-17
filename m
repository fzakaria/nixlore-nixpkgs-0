From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/image/repart-verity-store: support risc-v
Date: Tue, 17 Nov 2026 08:46:26 +0000
Message-ID: <589402.patch.6ffc2792e637@nixpkgs.nixlore.dev>
In-Reply-To: <589402@nixpkgs.nixlore.dev>
References: <589402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589402/commits/6ffc2792e63757f6a67699c76de82b4a45729117
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The partition types for RISC-V were missing. Adding those makes the
module work for RISC-V.
---
 nixos/modules/image/repart-verity-store.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
index 600e436a165d..98d57a381061 100644
--- a/nixos/modules/image/repart-verity-store.nix
+++ b/nixos/modules/image/repart-verity-store.nix
@@ -17,6 +17,7 @@ let
       {
         "x86_64" = "usr-x86-64";
         "arm64" = "usr-arm64";
+        "riscv" = if pkgs.stdenv.hostPlatform.is64bit then "usr-riscv64" else "usr-riscv32";
       }
       ."${pkgs.stdenv.hostPlatform.linuxArch}";
 
@@ -24,6 +25,7 @@ let
       {
         "x86_64" = "usr-x86-64-verity";
         "arm64" = "usr-arm64-verity";
+        "riscv" = if pkgs.stdenv.hostPlatform.is64bit then "usr-riscv64-verity" else "usr-riscv32-verity";
       }
       ."${pkgs.stdenv.hostPlatform.linuxArch}";
   };
