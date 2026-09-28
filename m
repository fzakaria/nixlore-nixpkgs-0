From: "VERA LVX" <veralvx@veralvx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro-database: init at 1.22.1-unstable-2026-09-27
Date: Mon, 28 Sep 2026 18:40:54 +0000
Message-ID: <567976.patch.6284abd34cf4@nixpkgs.nixlore.dev>
In-Reply-To: <567976@nixpkgs.nixlore.dev>
References: <567976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567976/commits/6284abd34cf40e1b1ba9a6bf95bdfabe5da02449
X-GitHub-Login: veralvx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package upstream game databases, cheat codes and database cursors using
the data-only install target. Include license and source attribution
documentation and support updates through unstableGitUpdater.

Propose maintenance by the existing Libretro team for review.

Assisted-by: OpenAI Codex (ChatGPT Work; GTP6 Astra)
---
 pkgs/by-name/li/libretro-database/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/li/libretro-database/package.nix

diff --git a/pkgs/by-name/li/libretro-database/package.nix b/pkgs/by-name/li/libretro-database/package.nix
new file mode 100644
index 000000000000..7dd90a2fb275
--- /dev/null
+++ b/pkgs/by-name/li/libretro-database/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "libretro-database";
+  version = "1.22.1-unstable-2026-09-27";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-database";
+    rev = "d5bae90b22018ce3c9c5a8eff4141a4768c8dd5f";
+    hash = "sha256-acbQgw3G5RwVzEGll82//dKA4pP/47R2kIJ4Ty4p/ME=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  postInstall = ''
+    install -Dm644 LICENSE "$out/share/licenses/libretro-database/LICENSE"
+    install -Dm644 README.md "$out/share/doc/libretro-database/README.md"
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
+  meta = {
+    description = "Game databases, cheat codes and database cursors for RetroArch";
+    homepage = "https://github.com/libretro/libretro-database";
+    license = lib.licenses.cc-by-sa-40;
+    teams = [ lib.teams.libretro ];
+    platforms = lib.platforms.all;
+  };
+}
