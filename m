From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.nethack: init at 0.14.1
Date: Sun, 14 Sep 2025 20:52:23 +0000
Message-ID: <442997.patch.89c6b7eca580@nixpkgs.nixlore.dev>
In-Reply-To: <442997@nixpkgs.nixlore.dev>
References: <442997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442997/commits/89c6b7eca580dad9916ccad2099aaee5ace66906
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages.nix  |  2 +
 .../manual-packages/nethack/default.nix       | 58 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/nethack/default.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 780f7903765b..7ef7a6df1d2a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -41,6 +41,8 @@ lib.packagesFromDirectoryRecursive {
 
   lua = callPackage ./manual-packages/lua { inherit (pkgs) lua; };
 
+  nethack = callPackage ./manual-packages/nethack { inherit (pkgs) nethack; };
+
   straight = callPackage ./manual-packages/straight { inherit (pkgs) git; };
 
   structured-haskell-mode = self.shm;
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nethack/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nethack/default.nix
new file mode 100644
index 000000000000..5570943c202e
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/nethack/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  nethack,
+  gzip,
+}:
+melpaBuild (
+  finalAttrs:
+  let
+    nethack-emacs = nethack.overrideAttrs (prev: {
+      patches = [ "${finalAttrs.src}/enh-${builtins.replaceStrings [ "." ] [ "" ] prev.version}.patch" ];
+      postPatch = (prev.postPatch or "") + ''
+        sed \
+          -e 's,^CFLAGS=-g,CFLAGS=,' \
+          -e '/^CFLAGS+=-g/d' \
+          -e 's,/bin/gzip,${gzip}/bin/gzip,g' \
+          -e 's,^WINTTYLIB=.*,WINTTYLIB=-lncurses,' \
+          -e 's,^GAMEPERM = 04755,GAMEPERM = 0755,' \
+          -i sys/unix/hints/lisp
+      '';
+      configurePhase = ''
+        pushd sys/unix
+        sh setup.sh hints/lisp
+        popd
+      '';
+    });
+  in
+  rec {
+    pname = "nethack";
+    version = "0.14.1";
+
+    src = fetchFromGitHub {
+      owner = "Feyorsh";
+      repo = "nethack-el";
+      rev = "v${builtins.replaceStrings [ "." ] [ "-" ] version}";
+      hash = "sha256-vy9FrIKnPBFKjpqxxOpfOZVE62juq08CWvchm17ksw0=";
+    };
+
+    postInstall = ''
+      mkdir -p $out/share/emacs/site-lisp/elpa/${pname}-${version}/build
+      cp ${nethack-emacs}/bin/nethack $out/share/emacs/site-lisp/elpa/${pname}-${version}/build/
+    '';
+
+    passthru.nethack = nethack-emacs;
+
+    meta = {
+      homepage = "https://github.com/Feyorsh/nethack-el";
+      description = "Emacs interface to the roguelike NetHack";
+      license = with lib.licenses; [
+        gpl2
+        bsd3
+        nethack-emacs.meta.license
+      ];
+      maintainers = with lib.maintainers; [ feyorsh ];
+    };
+  }
+)
