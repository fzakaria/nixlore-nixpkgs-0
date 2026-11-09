From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kepubify: 4.0.4 -> 5.0.0
Date: Mon, 09 Nov 2026 05:23:57 +0000
Message-ID: <585264.patch.19771c16f6d0@nixpkgs.nixlore.dev>
In-Reply-To: <585264@nixpkgs.nixlore.dev>
References: <585264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585264/commits/19771c16f6d045873ba3943a546bb9d2fe7ecee1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pgaskin/kepubify/compare/v4.0.4...v5.0.0
---
 pkgs/by-name/ke/kepubify/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ke/kepubify/package.nix b/pkgs/by-name/ke/kepubify/package.nix
index dd828ce5ef27..eb4ee165dd19 100644
--- a/pkgs/by-name/ke/kepubify/package.nix
+++ b/pkgs/by-name/ke/kepubify/package.nix
@@ -2,33 +2,39 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "kepubify";
-  version = "4.0.4";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "pgaskin";
     repo = "kepubify";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-H6W+C5twXit7Z9hLIJKAftbnvYDA9HAb9tR6yeQGRKI=";
+    hash = "sha256-KotwzKKEgqw+B23g2JOP6CErnuvRvKDn+7/0SpgSS1o=";
   };
 
-  vendorHash = "sha256-QOMLwDDvrDQAaK4M4QhBFTGD1CzblkDoA3ZqtCoRHtQ=";
+  vendorHash = "sha256-M4mZJmh+qVTJyoHSpNgjBJFwQhQf+w3/hZ8N/Ebe8gU=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${finalAttrs.version}"
+    "-X github.com/pgaskin/kepubify/v${lib.versions.major finalAttrs.version}/internal.Version=${finalAttrs.version}"
   ];
 
-  excludedPackages = [ "kobotest" ];
+  subPackages = [ "." ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
 
   meta = {
     description = "EPUB to KEPUB converter";
     homepage = "https://pgaskin.net/kepubify";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ zowoq ];
+    mainProgram = "kepubify";
   };
 })
