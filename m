From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 98/99] rustPlatform.fetchCargoVendor: try all manifests until one succeeds
Date: Wed, 08 Oct 2025 10:00:29 +0000
Message-ID: <449842.patch.415d9dded644@nixpkgs.nixlore.dev>
In-Reply-To: <449842@nixpkgs.nixlore.dev>
References: <449842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449842/commits/415d9dded6442a69c6a234cba87116304838876f
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the manifest isn't the topmost of its workspace, cargo metadata will fail.
In that case, we return None so the next found manifest is attempted.
See https://github.com/NixOS/nixpkgs/pull/445924#issuecomment-3334648753
---
 pkgs/build-support/rust/fetch-cargo-vendor-util.py | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 183b587c4217..534e635f2260 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -173,7 +173,13 @@ def get_manifest_metadata(manifest_path: Path) -> dict[str, Any]:
 
 
 def try_get_crate_manifest_path_from_mainfest_path(manifest_path: Path, crate_name: str) -> Path | None:
-    metadata = get_manifest_metadata(manifest_path)
+    try:
+        metadata = get_manifest_metadata(manifest_path)
+    except subprocess.CalledProcessError:
+        # If the manifest isn't the topmost of its workspace, cargo metadata will fail.
+        # In that case, we return None so the next found manifest is attempted.
+        # See https://github.com/NixOS/nixpkgs/pull/445924#issuecomment-3334648753
+        return None
 
     for pkg in metadata["packages"]:
         if pkg["name"] == crate_name:
