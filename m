From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maki: init at 0.6.5
Date: Sat, 12 Sep 2026 15:48:06 +0000
Message-ID: <562625.patch.f0b9fb42ac4f@nixpkgs.nixlore.dev>
In-Reply-To: <562625@nixpkgs.nixlore.dev>
References: <562625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562625/commits/f0b9fb42ac4f3fb0024355a85767815efe00532f
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tontinton/maki

Assisted-by: nix-init
---
 pkgs/by-name/ma/maki/package.nix | 70 ++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ma/maki/package.nix

diff --git a/pkgs/by-name/ma/maki/package.nix b/pkgs/by-name/ma/maki/package.nix
new file mode 100644
index 000000000000..a9f1b4b45d49
--- /dev/null
+++ b/pkgs/by-name/ma/maki/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  curl,
+  pkg-config,
+  openssl,
+  zlib,
+  stdenv,
+  wayland,
+  rtk,
+  makeWrapper,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "maki";
+  version = "0.6.5";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tontinton";
+    repo = "maki";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xRpMH/0j7aiCFXKKoiDlVC4wm/TGGMCte7YEBuzdDgY=";
+  };
+
+  cargoHash = "sha256-Gfp8gE7brcs5lb4uojQqtcOzdTkd0JRQJkhREeLQc9M=";
+
+  nativeBuildInputs = [
+    curl
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    curl
+    openssl
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wayland
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  # Uses https://github.com/rtk-ai/rtk if it is installed in $PATH
+  postInstall = ''
+    wrapProgram $out/bin/maki \
+      --prefix PATH : "${lib.makeBinPath [ rtk ]}"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Efficient AI coding agent extendable by neovim-like Lua plugins";
+    downloadPage = "https://github.com/tontinton/maki";
+    homepage = "https://maki.sh/";
+    changelog = "https://github.com/tontinton/maki/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "maki";
+  };
+})
