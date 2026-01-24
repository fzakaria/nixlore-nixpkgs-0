From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval/compare: don't try to get the attr of pkgs/by-name/README.md
Date: Sat, 24 Jan 2026 21:01:30 +0000
Message-ID: <483461.patch.8bfa778b7858@nixpkgs.nixlore.dev>
In-Reply-To: <483461@nixpkgs.nixlore.dev>
References: <483461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483461/commits/8bfa778b785816747638e6e809ea696af2ed2721
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3711d8fc80e5a4aae9b347770278db9d32970e1e)
---
 ci/eval/compare/maintainers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index 7f945f2c387f..6eb983c9c5f6 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -20,7 +20,7 @@ let
   # Extract attributes that changed from by-name paths.
   # This allows pinging reviewers for pure refactors.
   touchedattrs = lib.pipe changedpaths [
-    (lib.filter (changed: lib.hasPrefix "pkgs/by-name/" changed))
+    (lib.filter (changed: lib.hasPrefix "pkgs/by-name/" changed && changed != "pkgs/by-name/README.md"))
     (map (lib.splitString "/"))
     (map (path: lib.elemAt path 3))
     lib.unique
