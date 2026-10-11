From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stockfish: add riscv64-linux support
Date: Sun, 11 Oct 2026 05:30:51 +0000
Message-ID: <572703.patch.9e64f887fe6d@nixpkgs.nixlore.dev>
In-Reply-To: <572703@nixpkgs.nixlore.dev>
References: <572703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572703/commits/9e64f887fe6d64a80b103716b0e35a6cca3cd3f2
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stockfish/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/stockfish/package.nix b/pkgs/by-name/st/stockfish/package.nix
index 06bba69c1a84..dfe540fbde4b 100644
--- a/pkgs/by-name/st/stockfish/package.nix
+++ b/pkgs/by-name/st/stockfish/package.nix
@@ -27,6 +27,8 @@ let
       "armv8"
     else if stdenv.hostPlatform.isAarch32 then
       "armv7"
+    else if stdenv.hostPlatform.isRiscV64 then
+      "riscv64"
     else
       "unknown";
 
@@ -124,6 +126,7 @@ stdenv.mkDerivation rec {
       "aarch64-linux"
       "aarch64-darwin"
       "armv7l-linux"
+      "riscv64-linux"
     ];
     license = lib.licenses.gpl3Only;
   };
