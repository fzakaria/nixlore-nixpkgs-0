From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] webassemblyjs-cli: add updateScript
Date: Mon, 24 Nov 2025 23:39:30 +0000
Message-ID: <464747.patch.bdad45962fc0@nixpkgs.nixlore.dev>
In-Reply-To: <464747@nixpkgs.nixlore.dev>
References: <464747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464747/commits/bdad45962fc08920bf7d37219209cd1752116e99
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webassemblyjs-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/we/webassemblyjs-cli/package.nix b/pkgs/by-name/we/webassemblyjs-cli/package.nix
index 3dd8b359c655..36ff6d4864d2 100644
--- a/pkgs/by-name/we/webassemblyjs-cli/package.nix
+++ b/pkgs/by-name/we/webassemblyjs-cli/package.nix
@@ -8,6 +8,7 @@
   nodejs,
   makeBinaryWrapper,
   gcc,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "webassemblyjs-cli";
@@ -65,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Toolbox for WebAssembly";
     homepage = "https://webassembly.js.org";
