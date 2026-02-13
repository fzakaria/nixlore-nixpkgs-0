From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchCargoVendor: handle cargo metadata failures for git dependencies
Date: Fri, 13 Feb 2026 06:27:36 +0000
Message-ID: <490021.patch.03fbdb6e0b6f@nixpkgs.nixlore.dev>
In-Reply-To: <490021@nixpkgs.nixlore.dev>
References: <490021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490021/commits/03fbdb6e0b6f67f41436b3a892ec7b4331eda0d4
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When vendoring git dependencies, find_crate_manifest_in_tree() iterates
over all Cargo.toml files in the git tree and calls `cargo metadata` on
each to locate the target crate. However, some Cargo.toml files may have
unsatisfied path dependencies or other issues that cause `cargo metadata`
to fail with a non-zero exit code, aborting the entire vendor process.

This is the case for openai/codex which has git dependencies whose repos
contain Cargo.toml files with path dependencies that aren't available in
the fetched tree. The function try_get_crate_manifest_path_from_mainfest_path
is already designed to return None when the crate isn't found - catching
CalledProcessError and returning None is consistent with this contract
and allows the search to continue with other manifests.
---
 pkgs/build-support/rust/fetch-cargo-vendor-util.py | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 183b587c4217..352a406afc70 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -173,7 +173,11 @@ def get_manifest_metadata(manifest_path: Path) -> dict[str, Any]:
 
 
 def try_get_crate_manifest_path_from_mainfest_path(manifest_path: Path, crate_name: str) -> Path | None:
-    metadata = get_manifest_metadata(manifest_path)
+    try:
+        metadata = get_manifest_metadata(manifest_path)
+    except subprocess.CalledProcessError:
+        eprint(f"Warning: cargo metadata failed for {manifest_path}, skipping")
+        return None
 
     for pkg in metadata["packages"]:
         if pkg["name"] == crate_name:
