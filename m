From: "Electria" <117232210+Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/56] nixos-rebuild-ng: generalize diff_closures
Date: Mon, 16 Feb 2026 10:23:00 +0000
Message-ID: <490990.patch.aaae02bd2aa4@nixpkgs.nixlore.dev>
In-Reply-To: <490990@nixpkgs.nixlore.dev>
References: <490990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490990/commits/aaae02bd2aa4c99f6d3224ae099c7d20cac65038
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also adds support for remote hosts

Co-authored-by: Thiago Kenji Okada <thiagokokada@gmail.com>
---
 .../by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index 9ac72d824ba1..5726853dd8ba 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -537,16 +537,17 @@ def list_generations(profile: Profile) -> list[GenerationJson]:
             reverse=True,
         )
 
-def diff_closures(path_to_config: Path):
+def diff_closures(current_config: Path, new_config: Path, target_host: Remote | None = None):
     run_wrapper(
         [
             "nix",
             *FLAKE_FLAGS,
             "store",
             "diff-closures",
-            "/run/current-system",
-            path_to_config
-        ]
+            current_config,
+            new_config,
+        ],
+        remote=target_host,
     )
 
 
