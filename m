From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] widelands: disable building website tools
Date: Wed, 18 Nov 2026 23:24:34 +0000
Message-ID: <590150.patch.7cc4aa78473c@nixpkgs.nixlore.dev>
In-Reply-To: <590150@nixpkgs.nixlore.dev>
References: <590150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590150/commits/7cc4aa78473c636a123c7217686619e330f67385
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`OPTION_BUILD_WEBSITE_TOOLS` defaults to `ON` upstream
(https://github.com/widelands/widelands/blob/v1.3.1/CMakeLists.txt#L12),
building three ~20 MiB backend utilities for widelands.org
(`wl_create_spritesheet`, `wl_map_info`, `wl_map_object_info`).

Disable it to shrink `$out/bin` from ~80 MiB to ~20 MiB.

Assisted-by: Google Antigravity (Gemini 4 Carbon)
---
 pkgs/by-name/wi/widelands/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wi/widelands/package.nix b/pkgs/by-name/wi/widelands/package.nix
index 6593fb4c56ae..3e782e6b107f 100644
--- a/pkgs/by-name/wi/widelands/package.nix
+++ b/pkgs/by-name/wi/widelands/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
     "-DWL_INSTALL_BASEDIR=${placeholder "out"}/share/widelands" # for COPYING, Changelog, etc.
     "-DWL_INSTALL_DATADIR=${placeholder "out"}/share/widelands" # for game data
     "-DWL_INSTALL_BINDIR=${placeholder "out"}/bin"
+    "-DOPTION_BUILD_WEBSITE_TOOLS=OFF"
   ];
 
   nativeBuildInputs = [
