From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] kde: enable darwin for framework packages
Date: Sat, 08 Aug 2026 20:22:19 +0000
Message-ID: <550592.patch.a511a761307b@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/a511a761307bbfac038773a6893cdf0c6abdc570
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/lib/mk-kde-derivation.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 13f3603a3b0d..17819df0b396 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -162,6 +162,11 @@ let
     "meta"
   ];
 
+  repoPath = projectInfo.${pname}.repo_path or null;
+  # Enable darwin by default only for framework scope atm
+  # In other folders most of them tend to not work
+  isFramework = repoPath != null && lib.hasPrefix "frameworks/" repoPath;
+
   meta = {
     description = projectInfo.${pname}.description;
     homepage = "https://invent.kde.org/${projectInfo.${pname}.repo_path}";
@@ -169,7 +174,8 @@ let
     license = lib.filter (l: l != null) (map (l: licensesBySpdxId.${l}) licenseInfo.${pname});
     teams = [ lib.teams.qt-kde ];
     # Platforms are currently limited to what upstream tests in CI, but can be extended if there's interest.
-    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+    platforms =
+      lib.platforms.linux ++ lib.platforms.freebsd ++ lib.optionals isFramework lib.platforms.darwin;
   }
   // (args.meta or { });
 
