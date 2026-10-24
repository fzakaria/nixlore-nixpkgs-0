From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: remove check for vendorSha256
Date: Sat, 24 Oct 2026 00:23:15 +0000
Message-ID: <578103.patch.16c3134d9aa6@nixpkgs.nixlore.dev>
In-Reply-To: <578103@nixpkgs.nixlore.dev>
References: <578103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578103/commits/16c3134d9aa6b39fb17baec2a3bc90caedbade04
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This throw has been in place for over 2 years. Remove it.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/build-support/go/module.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index bbe918684a0f..cd74319c8c33 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -26,12 +26,7 @@ lib.extendMkDerivation {
       # The SRI hash of the vendored dependencies.
       # If `null`, it means the project either has no external dependencies
       # or the vendored dependencies are already present in the source tree.
-      vendorHash ? throw (
-        if args ? vendorSha256 then
-          "buildGoModule: Expect vendorHash instead of vendorSha256"
-        else
-          "buildGoModule: vendorHash is missing"
-      ),
+      vendorHash ? throw "buildGoModule: vendorHash is missing",
 
       # The go.sum file to track which can cause rebuilds.
       goSum ? null,
