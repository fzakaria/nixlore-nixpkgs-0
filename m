From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitrise: fix ldflags, remove unnecessary binary from output
Date: Sun, 27 Sep 2026 18:44:37 +0000
Message-ID: <567592.patch.d271b5c9d9f5@nixpkgs.nixlore.dev>
In-Reply-To: <567592@nixpkgs.nixlore.dev>
References: <567592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567592/commits/d271b5c9d9f580de4a0a52f5ee06b2f496975b21
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitrise/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
index af93eab9127d..e281329e66e5 100644
--- a/pkgs/by-name/bi/bitrise/package.nix
+++ b/pkgs/by-name/bi/bitrise/package.nix
@@ -18,15 +18,14 @@ buildGoModule (finalAttrs: {
   # many tests rely on writable $HOME/.bitrise and require network access
   doCheck = false;
 
-  # resolves error: main module (github.com/bitrise-io/bitrise/v2) does not contain package github.com/bitrise-io/bitrise/v2/integrationtests/config
-  excludedPackages = [
-    "./integrationtests"
-  ];
+  # Do not built other main packages in the repo (e.g. tools/gendocs, integrationtests)
+  subPackages = [ "." ];
 
   vendorHash = null;
   ldflags = [
-    "-X github.com/bitrise-io/bitrise/version.Commit=${finalAttrs.src.rev}"
-    "-X github.com/bitrise-io/bitrise/version.BuildNumber=0"
+    "-X github.com/bitrise-io/bitrise/v3/version.VERSION=${finalAttrs.src.rev}"
+    "-X github.com/bitrise-io/bitrise/v3/version.Commit=${finalAttrs.src.rev}"
+    "-X github.com/bitrise-io/bitrise/v3/version.BuildNumber=0"
   ];
   env.CGO_ENABLED = 0;
 
