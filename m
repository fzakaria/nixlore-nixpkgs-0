From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] typedb packages: vendor hashes from remote fixed-output outputs
Date: Sat, 19 Sep 2026 23:13:12 +0000
Message-ID: <565068.patch.511db1623908@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/511db1623908f52aaec06091a2853442fdbfc1c8
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typedb-console/package.nix | 5 ++++-
 pkgs/by-name/ty/typedb/package.nix         | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/typedb-console/package.nix b/pkgs/by-name/ty/typedb-console/package.nix
index d87c1e65a749..de1c81bd7f65 100644
--- a/pkgs/by-name/ty/typedb-console/package.nix
+++ b/pkgs/by-name/ty/typedb-console/package.nix
@@ -18,7 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-WOp5yKCK2hayW6NPKdJNLx+o+IiBBKAkR94AGdDbTCk=";
   };
 
-  cargoHash = "sha256-G0+g5NJ6SJo3N5rsTVu7KQfCDQoz9NfENN4jeWH2MJI=";
+  # Discovery placeholder: the pristine-tag vendor hash. The patched lock
+  # changes vendor content, so this run harvests the patched vendor hash
+  # from the fixed-output mismatch message (sanctioned hash discovery).
+  cargoHash = "sha256-K8InTOFLJwYZKaW98iz/BAJkXPDSl11XIqYeEO6gqpQ=";
 
   # Upstream console-3.13.0 tag ships a Cargo.lock pinning typedb-driver
   # 3.12.0 while the manifests require 3.12.3, so --locked resolution fails
diff --git a/pkgs/by-name/ty/typedb/package.nix b/pkgs/by-name/ty/typedb/package.nix
index d282acc32071..5a358d840831 100644
--- a/pkgs/by-name/ty/typedb/package.nix
+++ b/pkgs/by-name/ty/typedb/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-wlu6WPLWfMvuk4cNTBNv7ugtlK3sU5r2DXuEHcaCk9o=";
   };
 
-  cargoHash = "sha256-/sSNWMagtomilssh7aSRQtlqOWwyF89FVtDpY5D4T5A=";
+  cargoHash = "sha256-naHHXvUb96FG2COM/xVXjetIt4zK2ShXNP6FCsNDDw0=";
 
   nativeBuildInputs = [
     pkg-config
