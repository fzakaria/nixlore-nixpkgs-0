From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] kde: enable darwin for framework packages
Date: Sun, 09 Aug 2026 16:05:04 +0000
Message-ID: <550837.patch.073354954dee@nixpkgs.nixlore.dev>
In-Reply-To: <550837@nixpkgs.nixlore.dev>
References: <550837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550837/commits/073354954dee27ef374f0fe88ea58518d424853a
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/lib/mk-kde-derivation.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 9722380603b6..bc4b3124b4e4 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -163,6 +163,11 @@ let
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
@@ -170,7 +175,8 @@ let
     license = lib.filter (l: l != null) (map (l: licensesBySpdxId.${l}) licenseInfo.${pname});
     teams = [ lib.teams.qt-kde ];
     # Platforms are currently limited to what upstream tests in CI, but can be extended if there's interest.
-    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
+    platforms =
+      lib.platforms.linux ++ lib.platforms.freebsd ++ lib.optionals isFramework lib.platforms.darwin;
   }
   // (args.meta or { });
 
