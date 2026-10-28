From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kvmtool: add riscv32-linux support
Date: Wed, 28 Oct 2026 23:12:04 +0000
Message-ID: <580284.patch.7e4136e6ee63@nixpkgs.nixlore.dev>
In-Reply-To: <580284@nixpkgs.nixlore.dev>
References: <580284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580284/commits/7e4136e6ee63b41704a431126b68a9ddaa1f581a
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/kv/kvmtool/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kv/kvmtool/package.nix b/pkgs/by-name/kv/kvmtool/package.nix
index 7d078ed238a6..664a803c6b59 100644
--- a/pkgs/by-name/kv/kvmtool/package.nix
+++ b/pkgs/by-name/kv/kvmtool/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  withLibfdt = stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV64;
+  withLibfdt = stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isRiscV;
 in
 
 stdenv.mkDerivation {
@@ -58,6 +58,7 @@ stdenv.mkDerivation {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "riscv32-linux"
       "riscv64-linux"
     ];
     mainProgram = "lkvm";
