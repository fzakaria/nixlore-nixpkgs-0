From: "Yi-Jyun Pan" <me@pan93.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] d2: 0.8.1 -> 0.9.0
Date: Mon, 14 Sep 2026 07:06:05 +0000
Message-ID: <563115.patch.ee9370f46ec7@nixpkgs.nixlore.dev>
In-Reply-To: <563115@nixpkgs.nixlore.dev>
References: <563115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563115/commits/ee9370f46ec790bc604e796b0dddfaa7a44a856d
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d2/d2/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index 4be41b866941..0e83442723f5 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   git,
@@ -18,20 +18,24 @@ assert lib.assertMsg (
   withImageSupport -> lib.meta.availableOn stdenv.hostPlatform libdrm
 ) "d2: withImageSupport is not supported on ${stdenv.hostPlatform.system} (requires libdrm)";
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "d2";
-  version = "0.8.1";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "d2lang";
     repo = "d2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4RYKm8wq+KxzLQbd3sIEZLTy7xBtlWhJCHfggvkktXo=";
+    hash = "sha256-HhCktLU43Y/uje038axwO7tNqO353mV/JID223sBtd8=";
   };
 
-  vendorHash = "sha256-4IhAb3UeqSGX9jTdhWonf7lEBhUlUrrVt31NyfSoQF8=";
+  vendorHash = "sha256-LRvQ4diXmoZNnRomVv6HTni6jrJ8e0IHqxVmJhEFR/w=";
 
-  excludedPackages = [ "./e2etests" ];
+  excludedPackages = [
+    "./ci"
+    "./e2etests"
+    "./e2etests-cli"
+  ];
 
   ldflags = [
     "-s"
