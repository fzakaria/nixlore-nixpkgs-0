From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astwar: init at 0.4.5
Date: Thu, 08 Jan 2026 01:56:26 +0000
Message-ID: <477935.patch.6565b61b99d6@nixpkgs.nixlore.dev>
In-Reply-To: <477935@nixpkgs.nixlore.dev>
References: <477935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477935/commits/6565b61b99d69a3ea95841521538b9e8e07a12d0
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astwar/package.nix | 56 ++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/as/astwar/package.nix

diff --git a/pkgs/by-name/as/astwar/package.nix b/pkgs/by-name/as/astwar/package.nix
new file mode 100644
index 000000000000..4edc7c2d205b
--- /dev/null
+++ b/pkgs/by-name/as/astwar/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  fetchcvs,
+  ncurses,
+  texinfo,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation {
+  pname = "astwar";
+  version = "0.4.5";
+
+  src = fetchcvs {
+    cvsRoot = ":pserver:anonymous@cvs.savannah.nongnu.org:/sources/astwar";
+    module = "astwar";
+    date = "2002-07-21";
+    hash = "sha256-/9logwWAOtXfUQpcWw6zSsWQ3q983+E+K33+yHulCA0=";
+  };
+
+  NIX_CFLAGS_COMPILE = [
+    "-include"
+    "stdlib.h"
+    "-include"
+    "string.h"
+    "-DHAVE_VPRINTF=1"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    texinfo
+  ];
+
+  buildInputs = [ ncurses ];
+
+  postInstall = ''
+    install -Dm644 AUTHORS ChangeLog NEWS README astwar.pdf -t "$out/share/doc/astwar"
+    install -Dm644 COPYING -t "$out/share/licenses/astwar"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  meta = {
+    description = "2D Space Shooter";
+    homepage = "https://savannah.nongnu.org/projects/astwar";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ Zaczero ];
+    mainProgram = "astwar";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
