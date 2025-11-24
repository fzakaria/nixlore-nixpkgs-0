From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: fix versionSuffix
Date: Mon, 24 Nov 2025 21:32:17 +0000
Message-ID: <464703.patch.3916a96d0db1@nixpkgs.nixlore.dev>
In-Reply-To: <464703@nixpkgs.nixlore.dev>
References: <464703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464703/commits/3916a96d0db1d6725d888f66e40378ae6cafca54
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error in branch-off. This broke the `tested` job.
---
 nixos/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index c2c3619a300b..5fe44862992e 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -31,7 +31,7 @@ let
   version = fileContents ../.version;
   versionSuffix =
     (if stableBranch then "." else "beta")
-    + "${toString nixpkgs.revCount - 901827}.${nixpkgs.shortRev}";
+    + "${toString (nixpkgs.revCount - 901827)}.${nixpkgs.shortRev}";
 
   # Run the tests for each platform.  You can run a test by doing
   # e.g. ‘nix-build release.nix -A tests.login.x86_64-linux’,
