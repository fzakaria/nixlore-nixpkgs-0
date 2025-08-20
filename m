From: "dot-file" <Random145@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.stable: 2.91 -> 2.93
Date: Wed, 20 Aug 2025 06:09:00 +0000
Message-ID: <435185.patch.09a15ac32994@nixpkgs.nixlore.dev>
In-Reply-To: <435185@nixpkgs.nixlore.dev>
References: <435185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435185/commits/09a15ac329943015b163adcf72e644d5c537d354
X-GitHub-Login: dot-file
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The curl issue that made 2.92 and up unstable has been solved:
- https://git.lix.systems/lix-project/lix/issues/662#issuecomment-10236
- https://github.com/NixOS/nixpkgs/pull/396200

So there doesn't seem to be a reason not to make "stable" default to 2.93
---
 pkgs/tools/package-management/lix/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index efc0ef628b0a..eae83108141a 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -291,9 +291,7 @@ lib.makeExtensible (self: {
 
   latest = self.lix_2_93;
 
-  # Note: This is not yet 2.92 because of a non-deterministic `curl` error.
-  # See: https://git.lix.systems/lix-project/lix/issues/662
-  stable = self.lix_2_91;
+  stable = self.lix_2_93;
 
   # Previously, `nix-eval-jobs` was not packaged here, so we export an
   # attribute with the previously-expected structure for compatibility. This
