From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gx: modernize
Date: Sun, 26 Jul 2026 19:54:24 +0000
Message-ID: <546049.patch.e5a931a03658@nixpkgs.nixlore.dev>
In-Reply-To: <546049@nixpkgs.nixlore.dev>
References: <546049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546049/commits/e5a931a03658b516b2a86263cce8ee2d993a8076
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gx/gx/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gx/gx/package.nix b/pkgs/by-name/gx/gx/package.nix
index d84284e8e0ba..2a7c06ad0e0f 100644
--- a/pkgs/by-name/gx/gx/package.nix
+++ b/pkgs/by-name/gx/gx/package.nix
@@ -8,18 +8,19 @@ buildGoModule (finalAttrs: {
   pname = "gx";
   version = "0.14.3";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "whyrusleeping";
     repo = "gx";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jGtUsb2gm8dN45wniD+PYoUlk8m1ssrfj1a7PPYEYuo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jGtUsb2gm8dN45wniD+PYoUlk8m1ssrfj1a7PPYEYuo=";
   };
 
   vendorHash = "sha256-6tdVpMztaBjoQRVG2vaUWuvnPq05zjbNAX9HBiC50t0=";
 
   ldflags = [
     "-s"
-    "-w"
   ];
 
   meta = {
