From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-licence-detector: 0.8.0 -> 0.9.0
Date: Tue, 22 Jul 2025 13:52:24 +0000
Message-ID: <427450.patch.1757c02cde18@nixpkgs.nixlore.dev>
In-Reply-To: <427450@nixpkgs.nixlore.dev>
References: <427450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427450/commits/1757c02cde18cb0fbdbd67ac0b394bef5c01ef20
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elastic/go-licence-detector/releases/tag/v0.9.0
---
 pkgs/by-name/go/go-licence-detector/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-licence-detector/package.nix b/pkgs/by-name/go/go-licence-detector/package.nix
index 2e352c8cae7e..f4e1d3f66c8b 100644
--- a/pkgs/by-name/go/go-licence-detector/package.nix
+++ b/pkgs/by-name/go/go-licence-detector/package.nix
@@ -6,16 +6,21 @@
 
 buildGoModule rec {
   pname = "go-licence-detector";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "go-licence-detector";
     rev = "v${version}";
-    hash = "sha256-mytZc5sfYkzvdv53EVnM97fvfOPh+Y06j+aB8bhFv5o=";
+    hash = "sha256-z2fJsDnDhD/0fF1QEQIKB398TqAsug1Ye5LbGpJWyfE=";
   };
 
-  vendorHash = "sha256-7vIP5pGFH6CbW/cJp+DiRg2jFcLFEBl8dQzUw1ogTTA=";
+  postPatch = ''
+    substituteInPlace go.mod \
+      --replace-fail "go 1.24.5" "go 1.24"
+  '';
+
+  vendorHash = "sha256-quFa2gBPsyRMOBde+KsIF8NCHYSF+X9skvIWnpm2Nss=";
 
   meta = with lib; {
     description = "Detect licences in Go projects and generate documentation";
