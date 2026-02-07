From: "kieeps" <kieeps@kieeps.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Revert "skip broken cargo metadata"
Date: Sat, 07 Feb 2026 18:51:35 +0000
Message-ID: <488060.patch.5b477e234505@nixpkgs.nixlore.dev>
In-Reply-To: <488060@nixpkgs.nixlore.dev>
References: <488060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488060/commits/5b477e23450572a2205b008cfe9a06d6c8ed29eb
X-GitHub-Login: kieeps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 08682094db06c92f329702fe8e96471ba4319a47.
---
 pkgs/build-support/rust/fetch-cargo-vendor-util.py | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 49c9f9473914..183b587c4217 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -166,20 +166,14 @@ def create_vendor_staging(lockfile_path: Path, out_dir: Path) -> None:
             pool.starmap(download_tarball, tarball_args_gen)
 
 
-def get_manifest_metadata(manifest_path: Path) -> dict[str, Any] | None:
+def get_manifest_metadata(manifest_path: Path) -> dict[str, Any]:
     cmd = ["cargo", "metadata", "--format-version", "1", "--no-deps", "--manifest-path", str(manifest_path)]
-    try:
-        output = subprocess.check_output(cmd)
-    except subprocess.CalledProcessError:
-        eprint(f"Skipping manifest due to cargo metadata failure: {manifest_path}")
-        return None
+    output = subprocess.check_output(cmd)
     return json.loads(output)
 
 
 def try_get_crate_manifest_path_from_mainfest_path(manifest_path: Path, crate_name: str) -> Path | None:
     metadata = get_manifest_metadata(manifest_path)
-    if metadata is None:
-        return None
 
     for pkg in metadata["packages"]:
         if pkg["name"] == crate_name:
