From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] wast-refmt: add updateScript
Date: Mon, 24 Nov 2025 23:39:29 +0000
Message-ID: <464747.patch.d181f1e45f4e@nixpkgs.nixlore.dev>
In-Reply-To: <464747@nixpkgs.nixlore.dev>
References: <464747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464747/commits/d181f1e45f4e5a4933e3d7c88ee8a06c8b3aa2e4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wast-refmt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/wast-refmt/package.nix b/pkgs/by-name/wa/wast-refmt/package.nix
index c0805e922448..c72b6d8909db 100644
--- a/pkgs/by-name/wa/wast-refmt/package.nix
+++ b/pkgs/by-name/wa/wast-refmt/package.nix
@@ -8,6 +8,7 @@
   nodejs,
   makeBinaryWrapper,
   gcc,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wast-refmt";
@@ -59,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "WAST Reformatter";
     homepage = "https://webassembly.js.org";
