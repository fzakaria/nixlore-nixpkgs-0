From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paml: use cc instead of hardcoded gcc
Date: Mon, 09 Nov 2026 09:52:16 +0000
Message-ID: <585352.patch.e532bfea6ed2@nixpkgs.nixlore.dev>
In-Reply-To: <585352@nixpkgs.nixlore.dev>
References: <585352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585352/commits/e532bfea6ed2eb91479f1d11b9e5ad300119e1d1
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paml/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/paml/package.nix b/pkgs/by-name/pa/paml/package.nix
index 435bcafbc18a..274cd690391b 100644
--- a/pkgs/by-name/pa/paml/package.nix
+++ b/pkgs/by-name/pa/paml/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-D_POSIX_C_SOURCE";
 
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
   preBuild = ''
     cd ./src/
   '';
