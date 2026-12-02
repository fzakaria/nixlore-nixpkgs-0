From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steam-game-audio: init at 0-unstable-2026-11-26
Date: Wed, 02 Dec 2026 14:53:51 +0000
Message-ID: <596655.patch.48b93c55e9e7@nixpkgs.nixlore.dev>
In-Reply-To: <596655@nixpkgs.nixlore.dev>
References: <596655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596655/commits/48b93c55e9e76b142b4fe12d21eeaf7d69030864
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-game-audio/package.nix | 46 ++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/st/steam-game-audio/package.nix

diff --git a/pkgs/by-name/st/steam-game-audio/package.nix b/pkgs/by-name/st/steam-game-audio/package.nix
new file mode 100644
index 000000000000..796abd9f8180
--- /dev/null
+++ b/pkgs/by-name/st/steam-game-audio/package.nix
@@ -0,0 +1,46 @@
+{
+  extraBinaries ? [ ],
+  stdenvNoCC,
+  fetchFromGitHub,
+  gnused,
+  lib,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "steam-game-audio";
+  version = "0-unstable-2026-11-26";
+
+  src = fetchFromGitHub {
+    owner = "bockyx";
+    repo = "steam-wire";
+    rev = "4e685a46894c04f4a5eb9249c6a74a9754d95d57";
+    hash = "sha256-2YDc49ztU5EZU6wr/fImwQL2dpPD8LBsA6ZGyeiULSs=";
+  };
+
+  phases = [
+    "buildPhase"
+    "installPhase"
+  ];
+
+  nativeBuildInputs = [ gnused ];
+
+  buildPhase = ''
+    sed -i -e "s|^local EXTRA_BINARIES = {}$|local EXTRA_BINARIES = ${
+      lib.generators.toLua { multiline = false; } extraBinaries
+    }|"
+  '';
+
+  installPhase = ''
+    install -D $src/90-steam-game-audio.conf $out/share/wireplumber/wireplumber.conf.d/90-steam-game-audio.conf
+    install -D $src/steam-game-audio.lua $out/share/wireplumber/scripts/steam-game-audio.lua
+  '';
+
+  meta = with lib; {
+    description = "WirePlumber script to isolate game audio for Steam game recording";
+    homepage = "https://github.com/bockyx/steam-wire";
+    license = licenses.mit;
+    maintainers = with maintainers; [ justdeeevin ];
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+}
