From: "Nick Blumenauer" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jfrog-cli: 2.78.10 -> 2.98.0
Date: Fri, 06 Feb 2026 15:57:41 +0000
Message-ID: <487665.patch.7ed49e9fa6d1@nixpkgs.nixlore.dev>
In-Reply-To: <487665@nixpkgs.nixlore.dev>
References: <487665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487665/commits/7ed49e9fa6d10a23738b176bef3c87e5b0245a4b
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jfrog-cli/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jf/jfrog-cli/package.nix b/pkgs/by-name/jf/jfrog-cli/package.nix
index 6170f8031c66..019ac676831c 100644
--- a/pkgs/by-name/jf/jfrog-cli/package.nix
+++ b/pkgs/by-name/jf/jfrog-cli/package.nix
@@ -4,21 +4,22 @@
   fetchFromGitHub,
   nodejs,
   nix-update-script,
+  curl,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "jfrog-cli";
-  version = "2.78.10";
+  version = "2.98.0";
 
   src = fetchFromGitHub {
     owner = "jfrog";
     repo = "jfrog-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o3H+onnvGFGxUtFRYFHmrEQ5EqQCGP8n/NdqdEHNj84=";
+    hash = "sha256-ADVjR2l03p1/lGzThIeFNZbMGAQ2r5IwOJ7l/2JUbTc=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-jzjYFnctUwQUVC59JIsrHTIWCqYiZTurNFLn9zuM+18=";
+  vendorHash = "sha256-etxagQWxKlYmJCuvwa7VXKUfkK4EaDR2R4YPzfUx8ug=";
 
   checkFlags = "-skip=^TestReleaseBundle";
 
@@ -30,7 +31,10 @@ buildGoModule (finalAttrs: {
   # Some of the tests require a writable $HOME
   preCheck = "export HOME=$TMPDIR";
 
-  nativeCheckInputs = [ nodejs ];
+  nativeCheckInputs = [
+    nodejs
+    curl
+  ];
 
   passthru.updateScript = nix-update-script { };
 
