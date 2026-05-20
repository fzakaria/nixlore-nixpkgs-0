From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emmy-lua-code-style: fix build with gcc 15
Date: Wed, 20 May 2026 15:09:58 +0000
Message-ID: <522266.patch.c9d1090fc0e0@nixpkgs.nixlore.dev>
In-Reply-To: <522266@nixpkgs.nixlore.dev>
References: <522266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522266/commits/c9d1090fc0e0a9fa76c7dc95fb4f4a6709664355
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emmy-lua-code-style/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/em/emmy-lua-code-style/package.nix b/pkgs/by-name/em/emmy-lua-code-style/package.nix
index 0df147419dc4..7cf1f72aafd1 100644
--- a/pkgs/by-name/em/emmy-lua-code-style/package.nix
+++ b/pkgs/by-name/em/emmy-lua-code-style/package.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  # Vendored mimalloc-2.0.9 uses ATOMIC_VAR_INIT, removed in C23.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
