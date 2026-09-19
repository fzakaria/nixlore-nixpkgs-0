From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfium: add riscv64 support
Date: Sat, 19 Sep 2026 08:20:23 +0000
Message-ID: <564827.patch.ab760baed936@nixpkgs.nixlore.dev>
In-Reply-To: <564827@nixpkgs.nixlore.dev>
References: <564827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564827/commits/ab760baed936e6f14fb76bcebaa4890ac2c50f82
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfium/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
index e3b3dc711f94..ba31867e286f 100644
--- a/pkgs/by-name/pd/pdfium/package.nix
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -127,6 +127,8 @@ let
       "x64"
     else if platform.isAarch64 then
       "arm64"
+    else if platform.isRiscV64 then
+      "riscv64"
     else
       throw "unsupported CPU for pdfium";
   chromiumToolchain =
@@ -456,6 +458,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [
       "aarch64-darwin"
       "aarch64-linux"
+      "riscv64-linux"
       "x86_64-darwin"
       "x86_64-linux"
     ];
