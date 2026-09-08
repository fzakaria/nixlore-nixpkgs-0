From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/scripts/kde: fix Rust updates
Date: Tue, 08 Sep 2026 17:57:52 +0000
Message-ID: <561347.patch.623ba8ae24a3@nixpkgs.nixlore.dev>
In-Reply-To: <561347@nixpkgs.nixlore.dev>
References: <561347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561347/commits/623ba8ae24a3a3cc66bc12ed12fa966f07dc744f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/kde/generate-sources.py | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/maintainers/scripts/kde/generate-sources.py b/maintainers/scripts/kde/generate-sources.py
index 11a24f7c47ed..4d37cd8d614d 100755
--- a/maintainers/scripts/kde/generate-sources.py
+++ b/maintainers/scripts/kde/generate-sources.py
@@ -157,15 +157,17 @@ def main(pkgset: str, version: str, nixpkgs: pathlib.Path, sources_url: str | No
         json.dump(results, fd, indent=2)
 
     for project_name in projects_to_update_rust:
-            print(f"Updating cargoDeps hash for {pkgset}/{project_name}...")
-            subprocess.run([
-                "nix-update",
-                f"kdePackages.{project_name}",
-                "--version",
-                "skip",
-                "--override-filename",
-                pkg_file
-            ])
+        print(f"Updating cargoDeps hash for {pkgset}/{project_name}...")
+        pkg_dir = set_dir / project_name
+        pkg_file = pkg_dir / "default.nix"
+        subprocess.run([
+            "nix-update",
+            f"kdePackages.{project_name}",
+            "--version",
+            "skip",
+            "--override-filename",
+            pkg_file
+        ])
 
 
 if __name__ == "__main__":
