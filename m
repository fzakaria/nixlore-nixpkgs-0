From: "uncenter" <uncenter@uncenter.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vue-language-server: patch pnpm for failure on darwin
Date: Tue, 14 Jul 2026 18:16:49 +0000
Message-ID: <541901.patch.62a232f00916@nixpkgs.nixlore.dev>
In-Reply-To: <541901@nixpkgs.nixlore.dev>
References: <541901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541901/commits/62a232f009162f8f1eab3382f1804b10fa2c2923
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vue-language-server/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index da03e279fef6..a411ff662d5b 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -6,11 +6,15 @@
   pnpmConfigHook,
   pnpm_11,
   nodejs,
+  nodejs-slim_latest,
   nix-update-script,
   makeBinaryWrapper,
 }:
 let
-  pnpm = pnpm_11;
+  # Fix pnpm issue on darwin https://github.com/NixOS/nixpkgs/issues/525627.
+  pnpm = pnpm_11.override {
+    nodejs-slim = nodejs-slim_latest;
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vue-language-server";
