From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boring: 0.11.7 -> 0.13.0
Date: Mon, 04 May 2026 22:13:04 +0000
Message-ID: <516657.patch.f2232e218757@nixpkgs.nixlore.dev>
In-Reply-To: <516657@nixpkgs.nixlore.dev>
References: <516657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516657/commits/f2232e21875742f71d782b79b4ba531abb03f155
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boring/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/boring/package.nix b/pkgs/by-name/bo/boring/package.nix
index fe6a9fdab8b1..88287523f087 100644
--- a/pkgs/by-name/bo/boring/package.nix
+++ b/pkgs/by-name/bo/boring/package.nix
@@ -11,25 +11,30 @@
 
 buildGoModule (finalAttrs: {
   pname = "boring";
-  version = "0.11.7";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "alebeck";
     repo = "boring";
-    tag = finalAttrs.version;
-    hash = "sha256-RXLFIOGJEvE6kV14+rnN4zPV8bloikxjksdlSHQFwUU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9ei2Kl2590DY0S9jrc+MxsL5srxmwx8wD6uFlVQ6o4o=";
   };
 
   nativeBuildInputs = [
     installShellFiles
   ];
 
-  vendorHash = "sha256-/MAkVesn8ub2MrguWTueMI9+/lgCRdaXUEioHE/bg8w=";
+  subPackages = [ "cmd/boring" ];
+
+  vendorHash = "sha256-4YU0l2YhlMQzcKSMhXt3oEeCk87Yu90esiPelRs5/OQ=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${finalAttrs.version}"
+    "-X github.com/alebeck/boring/internal/buildinfo.Version=${finalAttrs.version}"
+    "-X github.com/alebeck/boring/internal/buildinfo.Commit=${
+      builtins.substring 0 5 finalAttrs.src.rev
+    }"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
