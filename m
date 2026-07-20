From: "cybardev" <50134239+cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cutefetch: init at 3.3.0
Date: Mon, 20 Jul 2026 20:59:55 +0000
Message-ID: <543971.patch.f16c5d14d6e8@nixpkgs.nixlore.dev>
In-Reply-To: <543971@nixpkgs.nixlore.dev>
References: <543971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543971/commits/f16c5d14d6e8ebbf9a22312791ed99f4176afaa3
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutefetch/package.nix | 85 +++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/cu/cutefetch/package.nix

diff --git a/pkgs/by-name/cu/cutefetch/package.nix b/pkgs/by-name/cu/cutefetch/package.nix
new file mode 100644
index 000000000000..905ea2063d67
--- /dev/null
+++ b/pkgs/by-name/cu/cutefetch/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  versionCheckHook,
+  nix-update-script,
+  bashNonInteractive,
+  coreutils,
+  findutils,
+  gawk,
+  gnugrep,
+  gnused,
+  ncurses,
+  procps,
+  wayland-utils,
+  xdpyinfo,
+  xprop,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cutefetch";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "cybardev";
+    repo = "cutefetch";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-OiQNIkaDuZHsKcLGtkhkbKr7oS0VVSYfYJvOTHH5gPo=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  dontPatchShebangs = true;
+  doInstallCheck = true;
+  versionCheckProgramArg = "-v";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ bashNonInteractive ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 cutefetch "$out/bin/cutefetch"
+    patchShebangs --host "$out/bin/cutefetch"
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    wrapProgram "$out/bin/cutefetch" \
+      --prefix PATH : ${
+        lib.makeBinPath (
+          [
+            coreutils
+            findutils
+            gawk
+            gnugrep
+            gnused
+            ncurses
+            procps
+          ]
+          ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
+            wayland-utils
+            xdpyinfo
+            xprop
+          ]
+        )
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tiny coloured fetch script with cute little animals";
+    homepage = "https://github.com/cybardev/cutefetch";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "cutefetch";
+    maintainers = with lib.maintainers; [
+      cybardev
+      Kalitsune
+    ];
+  };
+})
