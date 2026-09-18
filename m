From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vue-language-server: remove pnpm override
Date: Fri, 18 Sep 2026 18:34:54 +0000
Message-ID: <564682.patch.79431733f7a2@nixpkgs.nixlore.dev>
In-Reply-To: <564682@nixpkgs.nixlore.dev>
References: <564682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564682/commits/79431733f7a2a8af99af1bd54c2dababd52b320f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vue-language-server/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index b3dff276c236..7206916877fe 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -6,15 +6,11 @@
   pnpmConfigHook,
   pnpm_11,
   nodejs,
-  nodejs-slim_latest,
   nix-update-script,
   makeBinaryWrapper,
 }:
 let
-  # Fix pnpm issue on darwin https://github.com/NixOS/nixpkgs/issues/525627.
-  pnpm = pnpm_11.override {
-    nodejs-slim = nodejs-slim_latest;
-  };
+  pnpm = pnpm_11;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vue-language-server";
