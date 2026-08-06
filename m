From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxyromon: init at 0.24.0
Date: Thu, 06 Aug 2026 15:52:54 +0000
Message-ID: <549918.patch.7d32a683c000@nixpkgs.nixlore.dev>
In-Reply-To: <549918@nixpkgs.nixlore.dev>
References: <549918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549918/commits/7d32a683c000b0bf3ab7380d6767df1f6ba81563
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxyromon/package.nix | 90 ++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxyromon/package.nix

diff --git a/pkgs/by-name/ox/oxyromon/package.nix b/pkgs/by-name/ox/oxyromon/package.nix
new file mode 100644
index 000000000000..73396eaa3f07
--- /dev/null
+++ b/pkgs/by-name/ox/oxyromon/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  fetchFromGitHub,
+  bchunk,
+  cdrkit,
+  ctrtool,
+  dolphin-emu,
+  flips,
+  makeWrapper,
+  mame,
+  maxcso,
+  nsz,
+  p7zip,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+  wiimms-iso-tools,
+  xdelta,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oxyromon";
+  version = "0.24.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "alucryd";
+    repo = "oxyromon";
+    tag = finalAttrs.version;
+    hash = "sha256-xx3V+rwgvZdocTz6GU3mm3SlUJt2HNf2NNlIYO1J6zs=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  cargoHash = "sha256-P86umWTojzUzGyuVEz7qtZw5BUI2WxJBYdIFF5kr03Q=";
+
+  # Requires internet access
+  doCheck = false;
+
+  postFixup =
+    let
+      runtimeDeps = [
+        # disc images
+        bchunk
+        cdrkit
+        p7zip
+        # rom patching
+        flips
+        xdelta
+        # console-specific tools
+        ctrtool
+        dolphin-emu
+        mame.tools
+        maxcso
+        nsz
+        wiimms-iso-tools
+      ];
+    in
+    ''
+      wrapProgram $out/bin/oxyromon \
+        --prefix PATH : ${lib.makeBinPath runtimeDeps}
+    '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Rusty ROM organizer";
+    longDescription = ''
+      oxyROMon is a cross-platform opinionated CLI ROM organizer written in Rust.
+      Like most ROM managers, it checks ROM files against known good databases.
+      It is designed with archiving in mind, as such it only supports original and lossless ROM formats.
+      It can however export in various popular lossy formats, leaving the lossless ROM files untouched.
+      Sorting can be done in regions mode, in so-called 1G1R mode, or both.
+      Console, computer and arcade (WIP) systems are supported using Logiqx DAT files.
+      The first two require No-Intro or Redump DAT files, while the latter makes use MAME or FBNeo DAT files.
+    '';
+    homepage = "https://github.com/alucryd/oxyromon";
+    changelog = "https://github.com/alucryd/oxyromon/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dansbandit ];
+    platforms = lib.platforms.unix;
+    mainProgram = "oxyromon";
+  };
+})
