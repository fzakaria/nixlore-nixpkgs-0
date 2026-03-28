From: "Yus314" <shizhaoyoujie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kasane: init at 0.3.0
Date: Sat, 28 Mar 2026 23:39:19 +0000
Message-ID: <504539.patch.29ec9a8e8b55@nixpkgs.nixlore.dev>
In-Reply-To: <504539@nixpkgs.nixlore.dev>
References: <504539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504539/commits/29ec9a8e8b558ca0ecfc71ccdd41576e1448207a
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative frontend for the Kakoune text editor. Communicates with
Kakoune via JSON-RPC (kak -ui json) and provides a TUI backend
(crossterm) with an optional GPU backend (wgpu, feature-gated).

Includes WASM plugin runtime (wasmtime) for sandboxed, composable
editor plugins.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 maintainers/maintainer-list.nix    |  6 ++
 pkgs/by-name/ka/kasane/package.nix | 91 ++++++++++++++++++++++++++++++
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/ka/kasane/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79912e3c2ab9..152ff3c06527 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29998,6 +29998,12 @@
     name = "Yusuf Bera Ertan";
     keys = [ { fingerprint = "9270 66BD 8125 A45B 4AC4 0326 6180 7181 F60E FCB2"; } ];
   };
+  yus314 = {
+    email = "shizhaoyoujie@gmail.com";
+    github = "Yus314";
+    githubId = 91413196;
+    name = "minera";
+  };
   yusuf-duran = {
     github = "postgnostic";
     githubId = 37774475;
diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
new file mode 100644
index 000000000000..70384ea951d7
--- /dev/null
+++ b/pkgs/by-name/ka/kasane/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  kakoune,
+  makeWrapper,
+  withGui ? false,
+  vulkan-loader,
+  wayland,
+  wayland-protocols,
+  libxkbcommon,
+  libX11,
+  libXcursor,
+  libXrandr,
+  libXi,
+  fontconfig,
+  freetype,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "kasane";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "Yus314";
+    repo = "kasane";
+    rev = "v${version}";
+    hash = "sha256-Vc7gG9xHaKujv7jb2Gn+NDpRaQPDpNLa4e7dr79LbFI=";
+  };
+
+  cargoHash = "sha256-GLl/7PHmsN3cqqTbkN/wFgccQsuV8vqg4iSxh3ihXw4=";
+
+  cargoBuildFlags = [
+    "-p" "kasane"
+  ] ++ lib.optionals withGui [
+    "--features" "gui"
+  ];
+
+  doCheck = true;
+  cargoTestFlags = [ "-p" "kasane-core" "-p" "kasane-tui" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = lib.optionals (withGui && stdenv.hostPlatform.isLinux) [
+    vulkan-loader
+    wayland
+    wayland-protocols
+    libxkbcommon
+    libX11
+    libXcursor
+    libXrandr
+    libXi
+    fontconfig
+    freetype
+  ];
+
+  postInstall =
+    let
+      wrapArgs = lib.concatStringsSep " " (
+        [
+          "--prefix PATH : ${lib.makeBinPath [ kakoune ]}"
+        ]
+        ++ lib.optionals (withGui && stdenv.hostPlatform.isLinux) [
+          "--prefix LD_LIBRARY_PATH : ${
+            lib.makeLibraryPath [
+              vulkan-loader
+              wayland
+              libxkbcommon
+            ]
+          }"
+        ]
+      );
+    in
+    ''
+      wrapProgram $out/bin/kasane ${wrapArgs}
+    '';
+
+  meta = {
+    description = "Alternative frontend for the Kakoune text editor";
+    homepage = "https://github.com/Yus314/kasane";
+    license = with lib.licenses; [ mit asl20 ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ yus314 ];
+    mainProgram = "kasane";
+  };
+}
