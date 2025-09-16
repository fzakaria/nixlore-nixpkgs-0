From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-required-mounts: support new versions of Nix
Date: Tue, 16 Sep 2025 18:14:57 +0000
Message-ID: <443534.patch.5892f607b2de@nixpkgs.nixlore.dev>
In-Reply-To: <443534@nixpkgs.nixlore.dev>
References: <443534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443534/commits/5892f607b2de72dfa062be31a7503186e4d17a7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit 79d76340516247396a5318c27969c9d15c39ca6d)
---
 .../nix_required_mounts.py                    | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
index 6f05ee913a5a..448c9a1e46ab 100644
--- a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
+++ b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
@@ -61,11 +61,19 @@ def symlink_parents(p: Path) -> List[Path]:
     return out
 
 
-def get_strings(drv_env: dict, name: str) -> List[str]:
+def get_required_system_features(parsed_drv: dict) -> List[str]:
+    # Newer versions of Nix (since https://github.com/NixOS/nix/pull/13263) store structuredAttrs
+    # in the derivation JSON output.
+    if "structuredAttrs" in parsed_drv:
+        return parsed_drv["structuredAttrs"].get("requiredSystemFeatures", [])
+
+    # Older versions of Nix store structuredAttrs in the env as a JSON string.
+    drv_env = parsed_drv.get("env", {})
     if "__json" in drv_env:
-        return list(json.loads(drv_env["__json"]).get(name, []))
-    else:
-        return drv_env.get(name, "").split()
+        return list(json.loads(drv_env["__json"]).get("requiredSystemFeatures", []))
+
+    # Without structuredAttrs, requiredSystemFeatures is a space-separated string in env.
+    return drv_env.get("requiredSystemFeatures", "").split()
 
 
 def validate_mounts(pattern: Pattern) -> List[Tuple[PathString, PathString, bool]]:
@@ -140,8 +148,7 @@ def entrypoint():
     )
 
     parsed_drv = parsed_drv[canon_drv_path]
-    drv_env = parsed_drv.get("env", {})
-    required_features = get_strings(drv_env, "requiredSystemFeatures")
+    required_features = get_required_system_features(parsed_drv)
     required_features = list(filter(known_features.__contains__, required_features))
 
     patterns: List[Pattern] = list(
