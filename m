From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musializer: init at alpha2
Date: Fri, 08 Aug 2025 11:34:41 +0000
Message-ID: <431986.patch.558611a52d2c@nixpkgs.nixlore.dev>
In-Reply-To: <431986@nixpkgs.nixlore.dev>
References: <431986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431986/commits/558611a52d2c5b6a5cb747a206c254ec8ef5e7a2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musializer/package.nix | 106 +++++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/mu/musializer/package.nix

diff --git a/pkgs/by-name/mu/musializer/package.nix b/pkgs/by-name/mu/musializer/package.nix
new file mode 100644
index 000000000000..ef7cfc57b2bf
--- /dev/null
+++ b/pkgs/by-name/mu/musializer/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  libx11,
+  libxcursor,
+  libxrandr,
+  libxinerama,
+  libxi,
+  libGL,
+  alsa-lib,
+  libpulseaudio,
+  ffmpeg,
+  nix-update-script,
+}:
+
+let
+  xorgDeps = [
+    libx11
+    libxcursor
+    libxrandr
+    libxinerama
+    libxi
+  ];
+
+  # Audio backends are loaded with dlopen by miniaudio at runtime
+  runtimeLibs = xorgDeps ++ [
+    libGL
+    alsa-lib
+    libpulseaudio
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "musializer";
+  version = "alpha2";
+
+  src = fetchFromGitHub {
+    owner = "tsoding";
+    repo = "musializer";
+    tag = finalAttrs.version;
+    hash = "sha256-EKmdv1gVrsajyjFnV6hngGnct4NAZ5SwtPHA43VZDlI=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/{plug.c,musializer.c} \
+      --replace-fail './resources' "$out/share"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  buildInputs = xorgDeps;
+
+  propagatedUserEnvPkgs = [ ffmpeg ];
+
+  env.NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE"; # Ensure `ppoll` is available
+
+  configurePhase = ''
+    runHook preConfigure
+
+    $CC --output nob nob.c
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./nob
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 build/musializer -t $out/bin
+    wrapProgram $out/bin/musializer \
+      --suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibs} \
+      --suffix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}
+
+    cp --recursive resources $out/share
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Music Visualizer";
+    longDescription = ''
+      The project aims to make a tool for creating beautiful music
+      visualizations and rendering high quality videos of them.
+    '';
+    homepage = "https://github.com/tsoding/musializer";
+    changelog = "https://github.com/tsoding/musializer/blob/${finalAttrs.src.tag}/CHANGELOG.txt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "musializer";
+    platforms = lib.platforms.all;
+    badPlatforms = lib.platforms.darwin;
+  };
+})
