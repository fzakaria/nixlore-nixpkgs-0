From: "emilycares" <emilydoescare@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lely-core: Fix build, ignore warning
Date: Thu, 26 Nov 2026 19:51:06 +0000
Message-ID: <593795.patch.d18cf8787133@nixpkgs.nixlore.dev>
In-Reply-To: <593795@nixpkgs.nixlore.dev>
References: <593795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593795/commits/d18cf8787133fec9c878de4f904377157e6520bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c63e6f818b62aaff322efe72e0fb208feb491998)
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
