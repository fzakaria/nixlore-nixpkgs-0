From: "Electria" <117232210+Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos-rebuild-ng: adapt to general diff_closures
Date: Tue, 10 Feb 2026 20:54:39 +0000
Message-ID: <489208.patch.c1e16f898e73@nixpkgs.nixlore.dev>
In-Reply-To: <489208@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208/commits/c1e16f898e73574891eecab69537a864fbc56ac1
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also adds a check and warning for if the current_config is missing

Co-authored-by: Thiago Kenji Okada <thiagokokada@gmail.com>
---
 .../nixos-rebuild-ng/src/nixos_rebuild/services.py  | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index 95ff0bede090..2a49084c6f85 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -321,13 +321,12 @@ def build_and_activate_system(
             grouped_nix_args=grouped_nix_args,
         )
 
-    if args.diff and args.action in (
-        Action.SWITCH.value,
-        Action.BOOT.value,
-        Action.BUILD.value,
-        Action.TEST.value
-    ):
-        nix.diff_closures(path_to_config)
+    current_config = Path("/run/current-system")
+    if args.diff:
+        if current_config.exists():
+            nix.diff_closures(current_config=current_config, new_config=path_to_config, target_host=target_host)
+        else:
+            logger.warn(f"missing '{str(current_config)}', skipping configuration diff...")
 
     _activate_system(
         path_to_config=path_to_config,
