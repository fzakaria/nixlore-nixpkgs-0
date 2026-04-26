From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rustPlatform.fetchCargoVendor: use static.crates.io in v2
Date: Sun, 26 Apr 2026 01:44:51 +0000
Message-ID: <513551.patch.b5ed8059b80e@nixpkgs.nixlore.dev>
In-Reply-To: <513551@nixpkgs.nixlore.dev>
References: <513551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513551/commits/b5ed8059b80eef304f20d2f5e4f05a1840768346
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 46c59525781806719331927087f10e7efc433123)
---
 pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py b/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
index 1939bebf8316..a24f598cff53 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util-v2.py
@@ -68,7 +68,9 @@ def get_download_url_for_tarball(pkg: dict[str, Any]) -> str:
     if pkg["source"] != "registry+https://github.com/rust-lang/crates.io-index":
         raise Exception("Only the default crates.io registry is supported.")
 
-    return f"https://crates.io/api/v1/crates/{pkg["name"]}/{pkg["version"]}/download"
+    # Use static.crates.io (CDN) instead of crates.io/api to avoid the 1 req/sec
+    # rate limit on the API servers.
+    return f"https://static.crates.io/crates/{pkg["name"]}/{pkg["version"]}/download"
 
 
 def download_tarball(session: requests.Session, pkg: dict[str, Any], out_dir: Path) -> None:
