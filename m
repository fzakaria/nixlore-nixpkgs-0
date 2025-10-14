From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fireminipro: init at 0.0.7
Date: Tue, 14 Oct 2025 23:06:18 +0000
Message-ID: <452097.patch.918f43485be1@nixpkgs.nixlore.dev>
In-Reply-To: <452097@nixpkgs.nixlore.dev>
References: <452097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452097/commits/918f43485be12d7d8eb85f1c455d5befbeaa94ec
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fireminipro/package.nix | 61 +++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/fi/fireminipro/package.nix

diff --git a/pkgs/by-name/fi/fireminipro/package.nix b/pkgs/by-name/fi/fireminipro/package.nix
new file mode 100644
index 000000000000..b5109dbe72ad
--- /dev/null
+++ b/pkgs/by-name/fi/fireminipro/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  qt6,
+  minipro,
+  libxkbcommon,
+  mesa,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fireminipro";
+  version = "0.0.7";
+
+  src = fetchFromGitHub {
+    owner = "Jartza";
+    repo = "fireminipro";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+flVdPInMBnQgQyqXkbvrMcth0/4yII36xdjSnfe+wE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    minipro
+    libxkbcommon
+    mesa
+  ];
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    if [ "$system" = "x86_64-darwin" ] || [ "$system" = "aarch64-darwin" ]; then
+      install -D fireminipro.app/Contents/MacOS/fireminipro --target-directory=$out/bin
+    else
+      install -D fireminipro --target-directory=$out/bin
+    fi
+
+    runHook postInstall
+  '';
+
+  patches = [ ./darwin-finder.patch ];
+
+
+  meta = {
+    description = "Modern, cross-platform graphical front-end for the Minipro programmer software";
+    homepage = "https://github.com/Jartza/fireminipro";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nulleric ];
+    mainProgram = "fireminipro";
+  };
+})
