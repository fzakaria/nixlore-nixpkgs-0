From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] t-rex: drop
Date: Wed, 24 Sep 2025 08:04:16 +0000
Message-ID: <445739.patch.e9d3d97743b9@nixpkgs.nixlore.dev>
In-Reply-To: <445739@nixpkgs.nixlore.dev>
References: <445739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445739/commits/e9d3d97743b907c44c1a27b2af335f8570e90286
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md |  2 ++
 pkgs/by-name/t-/t-rex/package.nix    | 43 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 3 files changed, 3 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/t-/t-rex/package.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index fdb632369890..103cc0f6bb86 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -102,6 +102,8 @@
 
 - `victoriametrics` no longer contains VictoriaLogs components. These have been separated into the new package `victorialogs`.
 
+- `t-rex` has been removed due to being broken in nixpkgs and the upstream maintainer replacing it with the [BBOX project](https://www.bbox.earth/). To migrate to BBOX refer the [migration guide](https://www.bbox.earth/docs/tile-server/guides/#migration-from-t-rex).
+
 - `mx-puppet-discord` was removed from Nixpkgs along with its NixOS module as it was unmaintained and was the only user of sha1 hashes in tree.
 
 - `notary` has been removed because it was [archived upstream](https://github.com/notaryproject/.github/issues/70). Upstream recommends [`notation`](https://github.com/notaryproject/notation/) instead.
diff --git a/pkgs/by-name/t-/t-rex/package.nix b/pkgs/by-name/t-/t-rex/package.nix
deleted file mode 100644
index b202a5e52763..000000000000
--- a/pkgs/by-name/t-/t-rex/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  gdal,
-  openssl,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "t-rex";
-  version = "0.15.0-alpha3";
-
-  src = fetchFromGitHub {
-    owner = "t-rex-tileserver";
-    repo = "t-rex";
-    rev = "v${version}";
-    hash = "sha256-oZZrR86/acoyMX3vC1JGrpc8G+DEuplqfEAnaP+TBGU=";
-  };
-
-  cargoHash = "sha256-z0YpX1dMWcn2N6fKDbT7lYEQC5PaDNNHi4CW88d/dgI=";
-
-  nativeBuildInputs = [
-    pkg-config
-    rustPlatform.bindgenHook
-  ];
-
-  buildInputs = [
-    gdal
-    openssl
-  ];
-
-  meta = {
-    description = "Vector tile server specialized on publishing MVT tiles";
-    homepage = "https://t-rex.tileserver.ch/";
-    changelog = "https://github.com/t-rex-tileserver/t-rex/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    teams = [ lib.teams.geospatial ];
-    mainProgram = "t_rex";
-    platforms = lib.platforms.unix;
-    broken = true; # see https://github.com/t-rex-tileserver/t-rex/issues/320
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 24c58fc39df5..04cb6757a43e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1498,6 +1498,7 @@ mapAliases {
   synth = throw "'synth' has been removed because it is unmaintained"; # Added 2025-11-15
   system = warnAlias "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-28
   t1lib = throw "'t1lib' has been removed as it was broken and unmaintained upstream."; # Added 2025-06-11
+  t-rex = throw "'t-rex' has been removed due to being broken in nixpkgs and the maintainer upstream replacing it with `bbox`. See <https://www.bbox.earth/docs/tile-server/guides/#migration-from-t-rex>"; # Added 2025-11-13
   tamgamp.lv2 = tamgamp-lv2; # Added 2025-09-27
   taplo-cli = throw "'taplo-cli' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
   taplo-lsp = throw "'taplo-lsp' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
