From: "Bet4" <0xbet4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fff-c: init at 0.11.0
Date: Wed, 23 Sep 2026 10:20:18 +0000
Message-ID: <566135.patch.0572ccb383a1@nixpkgs.nixlore.dev>
In-Reply-To: <566135@nixpkgs.nixlore.dev>
References: <566135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566135/commits/0572ccb383a19ce4d9975a98b10372d33960f986
X-GitHub-Login: bet4it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/by-name/ff/fff-c/package.nix | 74 +++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/ff/fff-c/package.nix

diff --git a/pkgs/by-name/ff/fff-c/package.nix b/pkgs/by-name/ff/fff-c/package.nix
new file mode 100644
index 000000000000..25dc5ce88b06
--- /dev/null
+++ b/pkgs/by-name/ff/fff-c/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo-c,
+  buildPackages,
+  pkg-config,
+  libgit2,
+  testers,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "fff-c";
+  version = "0.11.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dmtrKovalenko";
+    repo = "fff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GSjvvdLkuezFUrHqiSeePa64VRb3tabOKZNqEE5XSAw=";
+  };
+
+  cargoHash = "sha256-VKI7MnqCGis78qmYuBkViT96ZhG4Wy9vARdnmGV048A=";
+
+  nativeBuildInputs = [
+    cargo-c
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+  ];
+
+  env.LIBGIT2_NO_VENDOR = "1";
+
+  # cargo-c (cbuild/cinstall/ctest) is required instead of cargoBuildHook/cargoInstallHook
+  # to generate C headers via cbindgen, pkg-config files, and shared/static C libraries.
+  buildPhase = ''
+    runHook preBuild
+    ${buildPackages.rust.envVars.setEnv} cargo cbuild -p fff-c -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ${buildPackages.rust.envVars.setEnv} cargo cinstall -p fff-c -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
+    runHook postInstall
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    ${buildPackages.rust.envVars.setEnv} cargo ctest -p fff-c -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
+    runHook postCheck
+  '';
+
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "C library and bindings for the fff file search engine";
+    homepage = "https://github.com/dmtrKovalenko/fff";
+    changelog = "https://github.com/dmtrKovalenko/fff/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bet4it ];
+    pkgConfigModules = [ "fff_c" ];
+    platforms = lib.platforms.unix;
+  };
+})
