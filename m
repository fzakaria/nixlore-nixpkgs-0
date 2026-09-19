From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] typedb-console: lock refresh via cargoPatches (applies in vendor derivation)
Date: Sat, 19 Sep 2026 23:13:14 +0000
Message-ID: <565068.patch.c42e5921d9ef@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/c42e5921d9efce1eb9051774e5c0954c2a86b913
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typedb-console/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/typedb-console/package.nix b/pkgs/by-name/ty/typedb-console/package.nix
index de1c81bd7f65..460d89f1d7ba 100644
--- a/pkgs/by-name/ty/typedb-console/package.nix
+++ b/pkgs/by-name/ty/typedb-console/package.nix
@@ -27,8 +27,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # 3.12.0 while the manifests require 3.12.3, so --locked resolution fails
   # on the pristine tag. Refresh it with the canonical `cargo update`
   # resolution (same change as typedb/typedb-tools#372); drop the patch
-  # once a release tag carries a current lock.
-  patches = [ ./lock-refresh.patch ];
+  # once a release tag carries a current lock. cargoPatches (not patches)
+  # so the refresh also applies inside the vendor derivation.
+  cargoPatches = [ ./lock-refresh.patch ];
 
   # This package ships the Console only (the task's "client"): the sibling
   # loader and typeql-check binaries stay in their own future packages.
