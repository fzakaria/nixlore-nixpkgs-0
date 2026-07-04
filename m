From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moyu: init at 0.15.1
Date: Sat, 04 Jul 2026 08:16:54 +0000
Message-ID: <538321.patch.8a6c4aa62fc8@nixpkgs.nixlore.dev>
In-Reply-To: <538321@nixpkgs.nixlore.dev>
References: <538321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538321/commits/8a6c4aa62fc83913f3cca1db336a98d48a8850f1
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moyu/package.nix | 78 ++++++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/mo/moyu/package.nix

diff --git a/pkgs/by-name/mo/moyu/package.nix b/pkgs/by-name/mo/moyu/package.nix
new file mode 100644
index 000000000000..3b9e96ed2c4e
--- /dev/null
+++ b/pkgs/by-name/mo/moyu/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  clang,
+  lld,
+  makeBinaryWrapper,
+  libopus,
+  alsa-lib,
+  udev,
+  wayland,
+  libxkbcommon,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "moyu";
+  version = "0.15.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Icemic";
+    repo = "moyu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GoCcFhUbWB5NBVKgqjejBGlyElbmeD4ry/dcbegb/1Y=";
+  };
+
+  cargoHash = "sha256-Jef2CjSuJISGHyrVpXkuG8PzP+C+xNDE3SlL8ldsiAo=";
+
+  nativeBuildInputs = [
+    pkg-config
+    clang # libquickjs-ng-sys
+    lld
+    rustPlatform.bindgenHook
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    libopus # audiopus_sys
+    alsa-lib
+    udev
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath (
+          finalAttrs.buildInputs
+          ++ [
+            wayland
+            libxkbcommon
+            libGL
+            libx11
+            libxcursor
+            libxi
+          ]
+        )
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
+  meta = {
+    description = "Cross-platform visual novel engine";
+    homepage = "https://momoyu.ink/";
+    downloadPage = "https://github.com/Icemic/moyu/releases";
+    license = lib.licenses.mpl20;
+    mainProgram = "moyu";
+    maintainers = with lib.maintainers; [ chillcicada ];
+  };
+})
