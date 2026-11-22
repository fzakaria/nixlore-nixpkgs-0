From: "emilycares" <emilydoescare@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lely-core: Fix build, ignore warning
Date: Sun, 22 Nov 2026 09:05:50 +0000
Message-ID: <591650.patch.c63e6f818b62@nixpkgs.nixlore.dev>
In-Reply-To: <591650@nixpkgs.nixlore.dev>
References: <591650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591650/commits/c63e6f818b62aaff322efe72e0fb208feb491998
X-GitHub-Login: emilycares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lely-core/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/le/lely-core/package.nix b/pkgs/by-name/le/lely-core/package.nix
index c972c9bdd9ef..c8f6110d7819 100644
--- a/pkgs/by-name/le/lely-core/package.nix
+++ b/pkgs/by-name/le/lely-core/package.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable";
+
   outputs = [
     "out"
     "dev"
