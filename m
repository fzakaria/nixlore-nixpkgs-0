From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitrise: 2.39.2 -> 2.39.3
Date: Thu, 16 Apr 2026 06:22:22 +0000
Message-ID: <510491.patch.ce91f1981f19@nixpkgs.nixlore.dev>
In-Reply-To: <510491@nixpkgs.nixlore.dev>
References: <510491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510491/commits/ce91f1981f19e200305374a0bda2bfe7f8684d40
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitrise/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
index 1a17df96a354..1d336f6e6a4d 100644
--- a/pkgs/by-name/bi/bitrise/package.nix
+++ b/pkgs/by-name/bi/bitrise/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "bitrise";
-  version = "2.39.2";
+  version = "2.39.3";
 
   src = fetchFromGitHub {
     owner = "bitrise-io";
     repo = "bitrise";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yduH5UkBwcp41pCeFyoOYtaTwvINrbMaQQlvmeRAXCY=";
+    hash = "sha256-rL/m5hV1PdNdE51h5xRsGy9Cuj3X/jnoyNnquJPnYfc=";
   };
 
   # many tests rely on writable $HOME/.bitrise and require network access
@@ -25,8 +25,9 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
   ldflags = [
-    "-X github.com/bitrise-io/bitrise/version.Commit=${finalAttrs.src.rev}"
-    "-X github.com/bitrise-io/bitrise/version.BuildNumber=0"
+    "-X github.com/bitrise-io/bitrise/v2/version.Commit=${finalAttrs.src.rev}"
+    "-X github.com/bitrise-io/bitrise/v2/version.VERSION=${finalAttrs.version}"
+    "-X github.com/bitrise-io/bitrise/v2/version.BuildNumber=0"
   ];
   env.CGO_ENABLED = 0;
 
