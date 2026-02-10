From: "Elec3137" <elec3137@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos-rebuild-ng: fix test failures due to early readlink()
Date: Tue, 10 Feb 2026 20:54:42 +0000
Message-ID: <489208.patch.e3a7e3dcf536@nixpkgs.nixlore.dev>
In-Reply-To: <489208@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208/commits/e3a7e3dcf53699e8b13f7e6007f51ce736ae376e
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
index ba8effa134a1..933c2f8de10e 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
@@ -321,10 +321,10 @@ def build_and_activate_system(
             grouped_nix_args=grouped_nix_args,
         )
 
-    current_config = Path("/run/current-system").readlink()
+    current_config = Path("/run/current-system")
     if args.diff:
         if current_config.exists():
-            nix.diff_closures(current_config=current_config, new_config=path_to_config, target_host=target_host)
+            nix.diff_closures(current_config=current_config.readlink(), new_config=path_to_config, target_host=target_host)
         else:
             logger.warning(f"missing '{str(current_config)}', skipping configuration diff...")
 
