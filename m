From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] webassemblyjs-repl: add updateScript
Date: Mon, 24 Nov 2025 23:39:31 +0000
Message-ID: <464747.patch.eb5bb5d1629e@nixpkgs.nixlore.dev>
In-Reply-To: <464747@nixpkgs.nixlore.dev>
References: <464747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464747/commits/eb5bb5d1629e45af89e336a2c2cc36aa99a8622a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webassemblyjs-repl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/we/webassemblyjs-repl/package.nix b/pkgs/by-name/we/webassemblyjs-repl/package.nix
index d564c7d541cd..cc33c6b9fb3f 100644
--- a/pkgs/by-name/we/webassemblyjs-repl/package.nix
+++ b/pkgs/by-name/we/webassemblyjs-repl/package.nix
@@ -8,6 +8,7 @@
   nodejs,
   makeBinaryWrapper,
   gcc,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "webassemblyjs-repl";
@@ -59,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "WebAssembly REPL";
     homepage = "https://webassembly.js.org";
