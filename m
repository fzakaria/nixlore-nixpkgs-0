From: "Francisco Sanabria" <fsanabria@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tine: init at 0.6.2
Date: Tue, 21 Jul 2026 06:00:53 +0000
Message-ID: <544077.patch.a8add3580ccd@nixpkgs.nixlore.dev>
In-Reply-To: <544077@nixpkgs.nixlore.dev>
References: <544077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544077/commits/a8add3580ccdcd589489134693e79197bb2b53a8
X-GitHub-Login: fcosanabria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tine/package.nix | 62 ++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ti/tine/package.nix

diff --git a/pkgs/by-name/ti/tine/package.nix b/pkgs/by-name/ti/tine/package.nix
new file mode 100644
index 000000000000..a79d5f2f7f7a
--- /dev/null
+++ b/pkgs/by-name/ti/tine/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  cargo-tauri,
+  nodejs,
+  npmHooks,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tine";
+  version = "0.6.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "martinkoutecky";
+    repo = "tine";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EP1tU1RNACpY3frS+5oNPKwrZ5mBszJx2yawnhia9Mg=";
+  };
+
+  cargoHash = "sha256-/zKrnBVN8O4uCWQ7Sz5dg3XY/BqrrViNHcadjWsTZPE=";
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-6hyzr7Tpc7PM+E6YYAdcnvwA+d5LUc9/RqNE0JuCoXw=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
+  ];
+
+  buildAndTestSubdir = "src-tauri";
+
+  tauriBuildFlags = [ "--no-bundle" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/tine $out/bin/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Fast, local, Logseq-compatible outliner";
+    homepage = "https://github.com/martinkoutecky/tine";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "tine";
+    maintainers = with lib.maintainers; [ fcosanabria ];
+    platforms = lib.platforms.linux;
+  };
+})
