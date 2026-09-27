From: "Zaechus" <zaechus@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nuked-sc55-clap: init at 0.12.0
Date: Sun, 27 Sep 2026 03:16:16 +0000
Message-ID: <567324.patch.93b753e89d0f@nixpkgs.nixlore.dev>
In-Reply-To: <567324@nixpkgs.nixlore.dev>
References: <567324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567324/commits/93b753e89d0fb0481a2c33350fae0870865db0c2
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosbox-staging/package.nix  |  6 ++
 pkgs/by-name/nu/nuked-sc55-clap/package.nix | 62 +++++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/nu/nuked-sc55-clap/package.nix

diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
index 83aff9a75f32..c24d880b0c13 100644
--- a/pkgs/by-name/do/dosbox-staging/package.nix
+++ b/pkgs/by-name/do/dosbox-staging/package.nix
@@ -25,12 +25,14 @@
   libx11,
   libxi,
   makeWrapper,
+  nuked-sc55-clap,
   opusfile,
   pkg-config,
   speexdsp,
   stdenv,
   testers,
   zlib-ng,
+  withNukedSc55 ? lib.meta.availableOn stdenv.hostPlatform nuked-sc55-clap,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -113,6 +115,10 @@ stdenv.mkDerivation (finalAttrs: {
     pushd $man/share/man/man1/
     ln -s dosbox.1.gz dosbox-staging.1.gz
     popd
+  ''
+  + lib.optionalString withNukedSc55 ''
+    mkdir -p $out/share/dosbox-staging/plugins
+    ln -s ${nuked-sc55-clap}/lib/clap/Nuked-SC55.clap $out/share/dosbox-staging/plugins/
   '';
 
   passthru = {
diff --git a/pkgs/by-name/nu/nuked-sc55-clap/package.nix b/pkgs/by-name/nu/nuked-sc55-clap/package.nix
new file mode 100644
index 000000000000..d60efd6bb8bb
--- /dev/null
+++ b/pkgs/by-name/nu/nuked-sc55-clap/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+  pkg-config,
+  speexdsp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nuked-sc55-clap";
+  version = "0.12.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "johnnovak";
+    repo = "Nuked-SC55-CLAP";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SWGREqAfnq/7KEAbAtE2m8p1QlyqW84szlgkUFmdex4=";
+  };
+
+  # Don't copy the bundle into ~/Library after building on macOS
+  postPatch = ''
+    sed -i '/add_custom_command(TARGET Nuked-SC55-CLAP POST_BUILD/,/^    )$/d' CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    speexdsp
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/clap
+    cp -r Nuked-SC55.clap $out/lib/clap/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLAP plugin of the Nuked SC-55 Roland SC-55 emulator";
+    longDescription = ''
+      Emulates the Roland SC-55 family of Sound Canvas synthesizers. The
+      original ROM files are required and are not included.
+    '';
+    homepage = "https://github.com/johnnovak/Nuked-SC55-CLAP";
+    changelog = "https://github.com/johnnovak/Nuked-SC55-CLAP/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
