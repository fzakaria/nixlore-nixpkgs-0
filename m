From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchCargoVendor: make crates.io URL configurable
Date: Tue, 30 Jun 2026 13:03:10 +0000
Message-ID: <537057.patch.cda468e67867@nixpkgs.nixlore.dev>
In-Reply-To: <537057@nixpkgs.nixlore.dev>
References: <537057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537057/commits/cda468e67867b99a18166ccdd9eaf1fc0528202f
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.section.md         |  4 ++++
 .../rust/fetch-cargo-vendor-util.py              | 16 +++++++++++++---
 pkgs/build-support/rust/fetch-cargo-vendor.nix   | 14 +++++++++++++-
 3 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index b700dde1c27c..d4ce3af7fe3c 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -465,6 +465,10 @@ also be used:
 * `patches`: patches to apply before vendoring. This is useful when
   the `Cargo.lock`/`Cargo.toml` files need to be patched before
   vendoring.
+* `cratesMirrorUrl`: the mirror used to download crates.io registry
+  tarballs. The download URL is constructed as
+  `${cratesMirrorUrl}/${name}/${version}/download`. When unset (the
+  default), the built-in crates.io mirror is used.
 
 If a `Cargo.lock` file is available, you can alternatively use the
 `importCargoLock` function. In contrast to `fetchCargoVendor`, this
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 825f07b175ee..033c0f8926ce 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -3,6 +3,7 @@ import hashlib
 import json
 import multiprocessing as mp
 import re
+import os
 import shutil
 import subprocess
 import sys
@@ -62,6 +63,17 @@ def download_file_with_checksum(session: requests.Session, url: str, destination
     return checksum
 
 
+# Default crates download mirror. Overridable via the
+# CARGO_VENDOR_CRATES_MIRROR_URL environment variable.
+# Use static.crates.io (CDN) instead of crates.io/api to avoid the 1 req/sec
+# rate limit on the API servers.
+DEFAULT_CRATES_MIRROR_URL = "https://static.crates.io/crates"
+
+
+def get_crates_mirror_url() -> str:
+    return os.environ.get("CARGO_VENDOR_CRATES_MIRROR_URL", DEFAULT_CRATES_MIRROR_URL).rstrip("/")
+
+
 def get_download_url_for_tarball(pkg: dict[str, Any]) -> str:
     # TODO: support other registries
     #       maybe fetch config.json from the registry root and get the dl key
@@ -69,9 +81,7 @@ def get_download_url_for_tarball(pkg: dict[str, Any]) -> str:
     if pkg["source"] != "registry+https://github.com/rust-lang/crates.io-index":
         raise Exception("Only the default crates.io registry is supported.")
 
-    # Use static.crates.io (CDN) instead of crates.io/api to avoid the 1 req/sec
-    # rate limit on the API servers.
-    return f"https://static.crates.io/crates/{pkg["name"]}/{pkg["version"]}/download"
+    return f"{get_crates_mirror_url()}/{pkg["name"]}/{pkg["version"]}/download"
 
 
 def download_tarball(session: requests.Session, pkg: dict[str, Any], out_dir: Path) -> None:
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 37a37f7b7bd2..390f659db332 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -45,6 +45,7 @@ let
     "version"
     "nativeBuildInputs"
     "hash"
+    "cratesMirrorUrl"
   ];
 
   fetchCargoVendorUtil = writers.writePython3Bin "fetch-cargo-vendor-util" {
@@ -65,6 +66,10 @@ in
   name ? if args ? pname && args ? version then "${args.pname}-${args.version}" else "cargo-deps",
   hash ? (throw "fetchCargoVendor requires a `hash` value to be set for ${name}"),
   nativeBuildInputs ? [ ],
+  # Mirror used to download tarballs. The download URL is constructed as
+  # "${cratesMirrorUrl}/${name}/${version}/download". When null, the default is
+  # used.
+  cratesMirrorUrl ? null,
   ...
 }@args:
 
@@ -106,7 +111,14 @@ let
       outputHashAlgo = if hash == "" then "sha256" else null;
       outputHashMode = "recursive";
     }
-    // removeAttrs args removedArgs
+    // removeAttrs args (removedArgs ++ [ "env" ])
+    // {
+      env =
+        lib.optionalAttrs (cratesMirrorUrl != null) {
+          CARGO_VENDOR_CRATES_MIRROR_URL = cratesMirrorUrl;
+        }
+        // (args.env or { });
+    }
   );
 in
 runCommand "${name}-vendor"
