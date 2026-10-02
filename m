From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] t-rex: drop
Date: Fri, 02 Oct 2026 22:00:05 +0000
Message-ID: <569598.patch.afdd54cfebb4@nixpkgs.nixlore.dev>
In-Reply-To: <569598@nixpkgs.nixlore.dev>
References: <569598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569598/commits/afdd54cfebb4d388606ab3095ddc067a995d59a3
X-GitHub-Login: autra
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
index b72c50e21834..4ef3efc76f0c 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -256,6 +256,8 @@
 Refer to [upstream upgrade instructions](https://goteleport.com/docs/upgrading/overview/)
 and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
 
+- `t-rex` has been removed due to being broken in nixpkgs and the upstream maintainer replacing it with the [BBOX project](https://www.bbox.earth/). To migrate to BBOX refer the [migration guide](https://www.bbox.earth/docs/tile-server/guides/#migration-from-t-rex).
+
 - The `asterisk-lts` package was changed to v22 from v18. The default `asterisk` package was changed to v22 from v20. Asterisk version 18 has been dropped due to being EOL. The `asterisk-stable` (v20) package was unchanged. You may need to update /var/lib/asterisk to match the template files in `${asterisk-...}/var/lib/asterisk`.
 
 - The `archipelago-minecraft` package was removed, as upstream no longer provides support for the Minecraft APWorld.
diff --git a/pkgs/by-name/t-/t-rex/package.nix b/pkgs/by-name/t-/t-rex/package.nix
deleted file mode 100644
index 62dfe3aa4491..000000000000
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
-    homepage = "https://t-rex.bbox.earth/";
-    changelog = "https://github.com/t-rex-tileserver/t-rex/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    teams = [ lib.teams.geospatial ];
-    mainProgram = "t_rex";
-    platforms = lib.platforms.unix;
-    broken = true; # see https://github.com/t-rex-tileserver/t-rex/issues/320
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 486bd1b0c24e..a5190b51b61a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2674,6 +2674,7 @@ mapAliases {
   syrics = throw "'syrics' has been removed because it has been archived upstream 2026-02-22. Upstream suggests librelyrics as a replacement, which is not yet packaged in nixpkgs."; # Added 2026-10-23
   system = warnAlias "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-28
   t1lib = throw "'t1lib' has been removed as it was broken and unmaintained upstream."; # Added 2025-06-11
+  t-rex = throw "'t-rex' has been removed due to being broken in nixpkgs and the maintainer upstream replacing it with `bbox`. See <https://www.bbox.earth/docs/tile-server/guides/#migration-from-t-rex>"; # Added 2026-11-15
   tabnine = throw "'tabnine' has been removed as its source is unavailable"; # Added 2026-10-03
   tamgamp.lv2 = tamgamp-lv2; # Added 2025-09-27
   taplo-cli = throw "'taplo-cli' has been renamed to/replaced by 'taplo'"; # Converted to throw 2025-10-27
