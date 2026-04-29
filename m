From: "Adrian Grucza" <adrian.grucza@iress.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jfrog-cli: add curl to nativeCheckInputs
Date: Wed, 29 Apr 2026 06:34:02 +0000
Message-ID: <514661.patch.11df6df94e49@nixpkgs.nixlore.dev>
In-Reply-To: <514661@nixpkgs.nixlore.dev>
References: <514661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514661/commits/11df6df94e49b425ce1028678877cef6c0b5c6b6
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following test:
--- FAIL: TestVisibilitySendUsage_RtCurl_E2E (0.01s)
    metrics_visibility_test.go:119: jf exec failed: exec: "curl": executable file not found in $PATH
---
 pkgs/by-name/jf/jfrog-cli/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jf/jfrog-cli/package.nix b/pkgs/by-name/jf/jfrog-cli/package.nix
index 6170f8031c66..b47cbfb3a24e 100644
--- a/pkgs/by-name/jf/jfrog-cli/package.nix
+++ b/pkgs/by-name/jf/jfrog-cli/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nodejs,
+  curl,
   nix-update-script,
 }:
 
@@ -30,7 +31,10 @@ buildGoModule (finalAttrs: {
   # Some of the tests require a writable $HOME
   preCheck = "export HOME=$TMPDIR";
 
-  nativeCheckInputs = [ nodejs ];
+  nativeCheckInputs = [
+    nodejs
+    curl
+  ];
 
   passthru.updateScript = nix-update-script { };
 
