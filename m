From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gopher: fix build with gcc15
Date: Tue, 05 May 2026 09:29:50 +0000
Message-ID: <516799.patch.32a3008f37d7@nixpkgs.nixlore.dev>
In-Reply-To: <516799@nixpkgs.nixlore.dev>
References: <516799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516799/commits/32a3008f37d7ab65437c7c26434ca2046994db4c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopher/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/gopher/package.nix b/pkgs/by-name/go/gopher/package.nix
index 68fd58df74d5..a944eeac0aa2 100644
--- a/pkgs/by-name/go/gopher/package.nix
+++ b/pkgs/by-name/go/gopher/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ ncurses ];
 
+  # C23 (GCC 15 default) rejects K&R empty-parens declarations as no-arg functions
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   preConfigure = "export LIBS=-lncurses";
 
   meta = {
