From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libron: init at 0.25
Date: Sat, 03 Oct 2026 18:03:03 +0000
Message-ID: <569912.patch.f5eae8614f7f@nixpkgs.nixlore.dev>
In-Reply-To: <569912@nixpkgs.nixlore.dev>
References: <569912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569912/commits/f5eae8614f7fb02402ab66225f91a3162c6fe2f8
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nicoverbruggen/libron

Assisted-by: nix-init
---
 pkgs/by-name/li/libron/package.nix | 57 ++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/li/libron/package.nix

diff --git a/pkgs/by-name/li/libron/package.nix b/pkgs/by-name/li/libron/package.nix
new file mode 100644
index 000000000000..f550a69c7bce
--- /dev/null
+++ b/pkgs/by-name/li/libron/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  installFonts,
+  python3,
+  ttfautohint,
+  fontforge,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libron";
+  version = "0.25";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "nicoverbruggen";
+    repo = "libron";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lvPlEWz/D6Ldmo29xp9e1eQIyHaLXa5c7Y+aP5e3F6Q=";
+  };
+
+  nativeBuildInputs = [
+    installFonts
+    ttfautohint
+    fontforge
+    (python3.withPackages (
+      ps: with ps; [
+        fonttools
+        brotli
+      ]
+    ))
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  buildPhase = ''
+    python3 ./build.py
+  '';
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  meta = {
+    description = "A manually tuned font revision of Readerly, with reduced and altered serifs, optimized for digital reading and e-readers. OFL licensed";
+    homepage = "https://github.com/nicoverbruggen/libron";
+    changelog = "https://github.com/nicoverbruggen/libron/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ iogamaster ];
+    mainProgram = "libron";
+    platforms = lib.platforms.all;
+  };
+})
