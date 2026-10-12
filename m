From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electrs: 0.11.0 -> 0.12.0
Date: Mon, 12 Oct 2026 20:47:46 +0000
Message-ID: <573362.patch.96b95434417d@nixpkgs.nixlore.dev>
In-Reply-To: <573362@nixpkgs.nixlore.dev>
References: <573362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573362/commits/96b95434417df943923b48336a28097a14c003e1
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 2 ++
 pkgs/by-name/el/electrs/package.nix  | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index f16c9c992d5f..38312ad741eb 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -289,6 +289,8 @@
   For more information, [see the project's website](https://www.hyphanet.org/freenet-renamed-to-hyphanet.html).
   The `freenet` user, group and `/var/lib/freenet` data directory are renamed to `hyphanet` on systems with `system.stateVersion` at `26.11` or newer.
 
+- `electrs` has been updated to 0.12.0 introducing new index format which requires reindexing! It also uses new bitcoind REST API endpoints (bitcoind>=31). See upstream changelog for details: [0.12.0](https://github.com/romanz/electrs/releases/tag/v0.12.0).
+
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/el/electrs/package.nix b/pkgs/by-name/el/electrs/package.nix
index 76e1101d16c6..a2bfdb2ca7be 100644
--- a/pkgs/by-name/el/electrs/package.nix
+++ b/pkgs/by-name/el/electrs/package.nix
@@ -10,18 +10,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "electrs";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "romanz";
     repo = "electrs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MDdxu+ITEEUs+DXKfRKlwStT94Bv8tYIqh2eQlqPgrQ=";
+    hash = "sha256-jsZ1rgIjw4M2IM57wJGk0MLV74npm51vAeunGTm/aCI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-D8edLG3Zr/Qsk42husi/Nw1wGjvMb71Enl8hbifvLbk=";
+    hash = "sha256-0DfrN6LOT4FQ6nU1lRgwlDAP6EBtbUds4RrZTXkSgsI=";
   };
 
   # needed for librocksdb-sys
