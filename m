From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcmojave-cursors: init at 0-unstable-2021-02-24
Date: Mon, 16 Mar 2026 07:52:14 +0000
Message-ID: <500330.patch.19ecafd1b7a6@nixpkgs.nixlore.dev>
In-Reply-To: <500330@nixpkgs.nixlore.dev>
References: <500330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500330/commits/19ecafd1b7a6678c6a792a18164f936242ea8da9
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcmojave-cursors/package.nix | 67 ++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcmojave-cursors/package.nix

diff --git a/pkgs/by-name/mc/mcmojave-cursors/package.nix b/pkgs/by-name/mc/mcmojave-cursors/package.nix
new file mode 100644
index 000000000000..fcde8d374663
--- /dev/null
+++ b/pkgs/by-name/mc/mcmojave-cursors/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fontconfig,
+  inkscape,
+  which,
+  writableTmpDirAsHomeHook,
+  xcursorgen,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "mcmojave-cursors";
+  version = "0-unstable-2021-02-24";
+
+  src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = "McMojave-cursors";
+    rev = "7d0bfc1f91028191cdc220b87fd335a235ee4439";
+    hash = "sha256-4YqSucpxA7jsuJ9aADjJfKRPgPR89oq2l0T1N28+GV0=";
+  };
+
+  strictDeps = true;
+
+  postPatch = ''
+    patchShebangs build.sh
+  '';
+
+  nativeBuildInputs = [
+    fontconfig
+    inkscape
+    which
+    writableTmpDirAsHomeHook
+    xcursorgen
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export FONTCONFIG_FILE="${fontconfig.out}/etc/fonts/fonts.conf"
+
+    rm -rf dist
+    ./build.sh
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -dm755 "$out/share/icons"
+    cp -a dist "$out/share/icons/McMojave-cursors"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "macOS Mojave-inspired X cursor theme";
+    homepage = "https://github.com/vinceliuice/McMojave-cursors";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ Zaczero ];
+    platforms = lib.platforms.unix;
+  };
+}
