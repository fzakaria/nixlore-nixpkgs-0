From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taradino{,-shareware}: init at 20251031
Date: Sat, 23 Aug 2025 19:50:23 +0000
Message-ID: <436275.patch.2745bd07633e@nixpkgs.nixlore.dev>
In-Reply-To: <436275@nixpkgs.nixlore.dev>
References: <436275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436275/commits/2745bd07633e40571d95e8e32913c6a40d84e29c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 .../by-name/ta/taradino-shareware/package.nix |  1 +
 pkgs/by-name/ta/taradino/package.nix          | 71 +++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ta/taradino-shareware/package.nix
 create mode 100644 pkgs/by-name/ta/taradino/package.nix

diff --git a/pkgs/by-name/ta/taradino-shareware/package.nix b/pkgs/by-name/ta/taradino-shareware/package.nix
new file mode 100644
index 000000000000..357921a4c9ef
--- /dev/null
+++ b/pkgs/by-name/ta/taradino-shareware/package.nix
@@ -0,0 +1 @@
+{ taradino }: taradino.override { buildShareware = true; }
diff --git a/pkgs/by-name/ta/taradino/package.nix b/pkgs/by-name/ta/taradino/package.nix
new file mode 100644
index 000000000000..7b3aef8e2819
--- /dev/null
+++ b/pkgs/by-name/ta/taradino/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchzip,
+  ninja,
+  cmake,
+  SDL2,
+  SDL2_mixer,
+  unzip,
+  buildShareware ? false,
+  withSharewareData ? buildShareware,
+}:
+assert withSharewareData -> buildShareware;
+
+let
+  datadir = "share/data/rott-shareware/";
+  sharewareData = fetchzip {
+    url = "http://icculus.org/rott/share/1rott13.zip";
+    hash = "sha256-l0pP+mNPAabGh7LZrwcB6KOhPRSycrZpAlPVTyDXc6Y=";
+    stripRoot = false;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "taradino" + lib.optionalString buildShareware "-shareware";
+  version = "20251031";
+
+  src = fetchFromGitHub {
+    owner = "fabiangreffrath";
+    repo = "taradino";
+    tag = finalAttrs.version;
+    hash = "sha256-Z3yAT4CxZIQ63F6G7ZUAdz2VK+8dcv6WHyQJ8Pmz4Zk=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ]
+  ++ lib.optionals withSharewareData [ unzip ];
+
+  buildInputs = [
+    SDL2
+    SDL2_mixer
+  ];
+
+  cmakeFlags =
+    lib.optionals buildShareware [
+      (lib.cmakeBool "TARADINO_SHAREWARE" true)
+      (lib.cmakeFeature "TARADINO_SUFFIX" "shareware")
+    ]
+    ++ lib.optionals withSharewareData [
+      (lib.cmakeFeature "TARADINO_DATADIR" "${placeholder "out"}/${datadir}")
+    ];
+
+  postInstall = lib.optionalString withSharewareData ''
+    mkdir -p "$out/${datadir}"
+    unzip -d "$out/${datadir}" ${sharewareData}/ROTTSW13.SHR
+  '';
+
+  meta = {
+    description = "SDL2 port of Rise of the Triad";
+    mainProgram = "taradino" + lib.optionalString buildShareware "-shareware";
+    homepage = "https://github.com/fabiangreffrath/taradino";
+    license =
+      with lib.licenses;
+      [ gpl2Plus ] ++ lib.optionals withSharewareData [ unfreeRedistributable ];
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    platforms = lib.platforms.all;
+  };
+})
