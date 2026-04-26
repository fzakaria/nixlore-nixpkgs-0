From: "ventu06" <ventu06g@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] screenie: init at 20120406
Date: Sun, 26 Apr 2026 20:42:48 +0000
Message-ID: <513781.patch.4d8b1bd07b43@nixpkgs.nixlore.dev>
In-Reply-To: <513781@nixpkgs.nixlore.dev>
References: <513781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513781/commits/4d8b1bd07b435affc1ea9d2894b668ebec995a1e
X-GitHub-Login: ventu06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screenie/package.nix | 63 ++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/sc/screenie/package.nix

diff --git a/pkgs/by-name/sc/screenie/package.nix b/pkgs/by-name/sc/screenie/package.nix
new file mode 100644
index 000000000000..3c73acc8189d
--- /dev/null
+++ b/pkgs/by-name/sc/screenie/package.nix
@@ -0,0 +1,63 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+  runCommand,
+  perl,
+  screen,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "screenie";
+  version = "20120406";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://downloads.sourceforge.net/project/screenie/screenie-${finalAttrs.version}.tar.gz";
+    hash = "sha256-g+XmSdOZTgPrkqDQoEoOx07jlzqDwcpLq5KPPTt22HA=";
+  };
+
+  buildInputs = [
+    perl
+    screen
+  ];
+
+  postPatch = ''
+    substituteInPlace screenie --replace-fail "my \$SCREEN = 'screen';" "my \$SCREEN = '${lib.getExe' screen "screen"}';"
+  '';
+
+  postInstall = ''
+    mkdir -p $out/{bin,share/man/man1}
+    cp screenie $out/bin/
+    cp screenie.1 $out/share/man/man1/
+  '';
+
+  passthru.tests = {
+    help =
+      runCommand "${finalAttrs.pname}-test-help"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          screenie --help 2>&1 > help.txt || true
+          grep "screenie - terminal screen-session handler\." help.txt
+          touch $out
+        '';
+  };
+
+  meta = {
+    description = "Lightweight GNU screen wrapper";
+    homepage = "https://sourceforge.net/projects/screenie/";
+    license = lib.licenses.artistic1;
+    longDescription = ''
+      screenie is a small and lightweight screen wrapper designed to simplify session selection on a system with multiple screen sessions.
+      screenie provides simple interactive menu to select the existing screen session or to create a new one.
+    '';
+    mainProgram = "screenie";
+    maintainers = [ lib.maintainers.ventu06 ];
+    platforms = lib.platforms.unix;
+  };
+
+})
