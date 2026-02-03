From: "Luminar Leaf" <80571430+LuminarLeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pub2nix.generatePackageGraph: use workspace package config
Date: Tue, 03 Feb 2026 06:19:04 +0000
Message-ID: <486480.patch.f761faf26d0d@nixpkgs.nixlore.dev>
In-Reply-To: <486480@nixpkgs.nixlore.dev>
References: <486480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486480/commits/f761faf26d0de18d7c5ab3d8e8666009b0d8cd11
X-GitHub-Login: LuminarLeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/pub2nix/package-graph.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dart/pub2nix/package-graph.py b/pkgs/build-support/dart/pub2nix/package-graph.py
index a63b5b042045..c9b962837239 100644
--- a/pkgs/build-support/dart/pub2nix/package-graph.py
+++ b/pkgs/build-support/dart/pub2nix/package-graph.py
@@ -25,7 +25,7 @@ def get_package(pubspec_path: Path, dev_dependencies: bool = False):
 
 
 def main() -> None:
-    package_config_file_path = Path(os.environ["packageConfig"])  # noqa: SIM112
+    package_config_file_path = Path(".dart_tool/package_config.json")
     with package_config_file_path.open("r", encoding="utf-8") as f:
         package_config = json.load(f)
     package_graph = []
