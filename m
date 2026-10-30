From: "Al Johri" <al.johri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stripe-cli: 1.43.2 -> 1.55.3
Date: Fri, 30 Oct 2026 22:21:19 +0000
Message-ID: <581159.patch.1e60cd5052a8@nixpkgs.nixlore.dev>
In-Reply-To: <581159@nixpkgs.nixlore.dev>
References: <581159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581159/commits/1e60cd5052a8157941056e85aa6effd335bb977a
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On platforms without plugin test artifacts (aarch64-linux and others),
the package deleted pkg/plugins/plugin_test.go. Other test files in
pkg/plugins now use helpers from it (runAutoUpgradeResolution), so the
package's tests no longer compiled there. Remove all of its test files.

Changelog: https://github.com/stripe/stripe-cli/releases/tag/v1.55.3

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/st/stripe-cli/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stripe-cli/package.nix b/pkgs/by-name/st/stripe-cli/package.nix
index f9a760e3d4f4..dbc0482a34d3 100644
--- a/pkgs/by-name/st/stripe-cli/package.nix
+++ b/pkgs/by-name/st/stripe-cli/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "stripe-cli";
-  version = "1.43.2";
+  version = "1.55.3";
 
   # required for tests
   __darwinAllowLocalNetworking = true;
@@ -21,9 +21,9 @@ buildGoModule (finalAttrs: {
     owner = "stripe";
     repo = "stripe-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FopjU7m6RbEJTekIFG2XppZ52U/TrFpipVUDWwngPJI=";
+    hash = "sha256-51DA7flo4Q0c1mLI8FmwNjYi8/dlIZVzvKLysG1SO9E=";
   };
-  vendorHash = "sha256-6z6jfRMmEll1703xUJYSc4WU7CN7tMMyidNtay6vo2M=";
+  vendorHash = "sha256-pgL25vTwQcpwljwqEKdUar8sjJS8YYPWpBBCnGh08+o=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -54,7 +54,8 @@ buildGoModule (finalAttrs: {
         ]
       )
       ''
-        rm pkg/plugins/plugin_test.go
+        # The other test files in pkg/plugins use helpers from plugin_test.go.
+        rm pkg/plugins/*_test.go
       '';
 
   checkFlags =
