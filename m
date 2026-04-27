From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retoc: init at 0.1.5
Date: Mon, 27 Apr 2026 10:09:00 +0000
Message-ID: <513969.patch.1bce611e9ab3@nixpkgs.nixlore.dev>
In-Reply-To: <513969@nixpkgs.nixlore.dev>
References: <513969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513969/commits/1bce611e9ab34a0b6de86dedb4351857b3011a09
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.1 Sol)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/re/retoc/package.nix | 65 +++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/re/retoc/package.nix

diff --git a/pkgs/by-name/re/retoc/package.nix b/pkgs/by-name/re/retoc/package.nix
new file mode 100644
index 000000000000..15188b3f4709
--- /dev/null
+++ b/pkgs/by-name/re/retoc/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchurl,
+  makeWrapper,
+  rustPlatform,
+  stdenv,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "retoc";
+  version = "0.1.5";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "trumank";
+    repo = "retoc";
+    tag = "v${version}";
+    hash = "sha256-rpDBDViype47oIPfTwlsjRlF9rLDIu3NSGGV46YP8jQ=";
+  };
+
+  cargoHash = "sha256-jevIk0XXQbGMA8M94tti8UuXlpcjagpcPCB7PXKewLE=";
+
+  oodleLib = fetchurl {
+    url = "https://raw.githubusercontent.com/WorkingRobot/OodleUE/a4c95b32ab07c3f35dce7e7c52b0f8cbfd3a7765/Engine/Source/Programs/Shared/EpicGames.Oodle/Sdk/2.9.10/linux/lib/liboo2corelinux64.so.9";
+    hash = "sha256-7X6Y9wvhJUqAZE79OuRC/2H4VKL+neuwuXi5UomITpw=";
+  };
+
+  cargoBuildFlags = [
+    "-p"
+    "retoc_cli"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "retoc_cli"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    install -Dm444 ${oodleLib} "$out/bin/liboo2corelinux64.so.9"
+    wrapProgram "$out/bin/retoc" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unreal Engine IoStore CLI packing and unpacking tool";
+    homepage = "https://github.com/trumank/retoc";
+    changelog = "https://github.com/trumank/retoc/releases/tag/v${version}";
+    license = with lib.licenses; [
+      mit
+      unfreeRedistributable
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    maintainers = with lib.maintainers; [ caniko ];
+    mainProgram = "retoc";
+    platforms = [ "x86_64-linux" ];
+  };
+}
