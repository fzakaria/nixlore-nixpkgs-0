From: "s0me1newithhand7s" <117505144+s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spoofdpi: 0.12.0 -> 1.2.0
Date: Tue, 16 Dec 2025 11:47:04 +0000
Message-ID: <471328.patch.2873fc1621b4@nixpkgs.nixlore.dev>
In-Reply-To: <471328@nixpkgs.nixlore.dev>
References: <471328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471328/commits/2873fc1621b4996b566b1ff7cb39c9547bb69d72
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: s0me1newithhand7s <117505144+s0me1newithhand7s@users.noreply.github.com>
---
 pkgs/by-name/sp/spoofdpi/package.nix | 31 ++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
index 8f029500391c..6824d92eabda 100644
--- a/pkgs/by-name/sp/spoofdpi/package.nix
+++ b/pkgs/by-name/sp/spoofdpi/package.nix
@@ -1,26 +1,39 @@
 {
   lib,
-  fetchFromGitHub,
+  stdenv,
+  libpcap,
   buildGoModule,
+  fetchFromGitHub,
 }:
-
-buildGoModule rec {
-  pname = "SpoofDPI";
-  version = "0.12.0";
+buildGoModule (finalAttrs: {
+  pname = "spoofdpi";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "xvzc";
     repo = "SpoofDPI";
-    rev = "v${version}";
-    hash = "sha256-m4fhFhZLuWT1diDlDTmTsNrckKTjhEZbhciv44FZcro=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-5NBOsklCAGDRPSdkglCDgkXQp2aeo2g0EcqecsLJT6o=";
   };
 
-  vendorHash = "sha256-47Gt5SI6VXq4+1T0LxFvQoYNk+JqTt3DonDXLfmFBzw=";
+  vendorHash = "sha256-WqIAE5j3pqyGg5fdA75h9r40QB/lLQO7lgJyI3P7Jgk=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    libpcap
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.build=nixpkgs"
+  ];
 
   meta = {
     homepage = "https://github.com/xvzc/SpoofDPI";
     description = "Simple and fast anti-censorship tool written in Go";
+    mainProgram = "${finalAttrs.pname}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ s0me1newithhand7s ];
   };
-}
+})
