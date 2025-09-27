From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myman: init at 0.7
Date: Sat, 27 Sep 2025 14:28:04 +0000
Message-ID: <446654.patch.ad63484776d6@nixpkgs.nixlore.dev>
In-Reply-To: <446654@nixpkgs.nixlore.dev>
References: <446654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446654/commits/ad63484776d64069f03a74d212455f7c8b35dad5
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myman/package.nix | 55 +++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/my/myman/package.nix

diff --git a/pkgs/by-name/my/myman/package.nix b/pkgs/by-name/my/myman/package.nix
new file mode 100644
index 000000000000..3b049cc5506d
--- /dev/null
+++ b/pkgs/by-name/my/myman/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  groff,
+  mandoc,
+  ncurses,
+  nix-update-script,
+  util-linux,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "myman";
+  version = "0.7.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/myman/myman/myman-${finalAttrs.version}.tar.gz";
+    hash = "sha256-MalLLIlJo10Y7tNej2hYAfv+txQYo8Aer79xDOlaKSs=";
+  };
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    groff
+    mandoc
+    util-linux
+  ];
+  buildInputs = [ ncurses ];
+
+  configureFlags = [
+    "--with-ncursesw"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-D_XOPEN_SOURCE=600"
+    "-D_GNU_SOURCE"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Text-mode videogame inspired by Namco's Pac-Man";
+    homepage = "https://myman.sourceforge.io/";
+    license = lib.licenses.mit;
+    mainProgram = "myman";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Zaczero ];
+  };
+})
