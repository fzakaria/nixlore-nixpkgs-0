From: "Laurent Le Houerou" <laurent@lehouerou.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waves: 0.1.49 -> 0.1.51
Date: Mon, 23 Nov 2026 08:17:15 +0000
Message-ID: <592010.patch.cde2eb890a40@nixpkgs.nixlore.dev>
In-Reply-To: <592010@nixpkgs.nixlore.dev>
References: <592010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592010/commits/cde2eb890a4054ba6c601e6b77e60031315612a1
X-GitHub-Login: llehouerou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waves/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/waves/package.nix b/pkgs/by-name/wa/waves/package.nix
index 92959238008a..b73184e6c25a 100644
--- a/pkgs/by-name/wa/waves/package.nix
+++ b/pkgs/by-name/wa/waves/package.nix
@@ -10,16 +10,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "waves";
-  version = "0.1.49";
+  version = "0.1.51";
 
   src = fetchFromGitHub {
     owner = "llehouerou";
     repo = "waves";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AtZNCmP/SBkAcrLWTXMqJLBQyRVtP3msFrFwClfjWQQ=";
+    hash = "sha256-N+FEfYB8e7cdPbyGnwaOYrUUP/lvN4AAk+MsktIIkd0=";
   };
 
-  vendorHash = "sha256-BaV+vxePa3x089DSTrncFfVe/asgetB6URgGDjQRsuA=";
+  vendorHash = "sha256-CpAkWIJZJokJZhGMtr2h/aXDRV1JIsf3nVhNV5U0Bg0=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${finalAttrs.version}"
+    "-X github.com/llehouerou/waves/internal/version.Version=${finalAttrs.version}"
   ];
 
   doCheck = !stdenv.hostPlatform.isDarwin;
