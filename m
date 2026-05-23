From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extism-js-core: fix missing `iconv` on darwin
Date: Sat, 23 May 2026 18:52:28 +0000
Message-ID: <523442.patch.f81323cf874e@nixpkgs.nixlore.dev>
In-Reply-To: <523442@nixpkgs.nixlore.dev>
References: <523442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523442/commits/f81323cf874e8f8be68ac255b36beb141577ef2c
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extism-js-core/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ex/extism-js-core/package.nix b/pkgs/by-name/ex/extism-js-core/package.nix
index f3942d3a1e6d..7ad0eeaeb046 100644
--- a/pkgs/by-name/ex/extism-js-core/package.nix
+++ b/pkgs/by-name/ex/extism-js-core/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   fetchNpmDeps,
   lib,
+  libiconv,
   lld,
   nodejs,
   npmHooks,
@@ -56,6 +57,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     npmHooks.npmConfigHook
     rustPlatform.bindgenHook
   ];
+  buildInputs = lib.optionals stdenv.buildPlatform.isDarwin [
+    libiconv
+  ];
 
   # io-extras v0.18.4 uses #![feature]
   env.RUSTC_BOOTSTRAP = 1;
