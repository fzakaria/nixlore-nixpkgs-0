From: "Schahin Rouhanizadeh" <schahin@rouhanizadeh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flyctl: 0.3.209 -> 0.4.15
Date: Tue, 23 Dec 2025 10:43:52 +0000
Message-ID: <473544.patch.49229b4b762a@nixpkgs.nixlore.dev>
In-Reply-To: <473544@nixpkgs.nixlore.dev>
References: <473544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473544/commits/49229b4b762aab96cd65cf99cb319e0787715439
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyctl/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index f302dbac2dd3..519fc60b7e08 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -7,11 +7,12 @@
   flyctl,
   installShellFiles,
   git,
+  rake,
 }:
 
 buildGoModule rec {
   pname = "flyctl";
-  version = "0.3.209";
+  version = "0.4.15";
 
   src = fetchFromGitHub {
     owner = "superfly";
@@ -21,11 +22,11 @@ buildGoModule rec {
       cd "$out"
       git rev-parse HEAD > COMMIT
     '';
-    hash = "sha256-sH2owlQOB2rRLSKbj6LWwQeuYJUjdqiDxCRKMEBpUbU=";
+    hash = "sha256-2xl4dAP+9kTPkhFfXLNw00krB7zC10em1vAULTBKqvQ=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-AaUscVllqhDivsAc5SDbfiXDWPs/x1f7kqdr6Qhf8mg=";
+  vendorHash = "sha256-xVRLH1H7HhxaR9L+N+qE4kwqjMyie+JjeXpXvwRKa5A=";
 
   subPackages = [ "." ];
 
@@ -54,6 +55,8 @@ buildGoModule rec {
     GOOS= GOARCH= CGO_ENABLED=0 go generate ./...
   '';
 
+  nativeCheckInputs = [ rake ];
+
   preCheck = ''
     HOME=$(mktemp -d)
   '';
