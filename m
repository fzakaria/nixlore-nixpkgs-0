From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] grc: move to by-name
Date: Wed, 06 Aug 2025 19:19:09 +0000
Message-ID: <431546.patch.6bb7ba540ca0@nixpkgs.nixlore.dev>
In-Reply-To: <431546@nixpkgs.nixlore.dev>
References: <431546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431546/commits/6bb7ba540ca0b592a95311605947949d437ee319
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grc/package.nix | 58 +++++++++++++++++++++++++++++++++
 pkgs/tools/misc/grc/default.nix | 58 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/gr/grc/package.nix
 delete mode 100644 pkgs/tools/misc/grc/default.nix

diff --git a/pkgs/by-name/gr/grc/package.nix b/pkgs/by-name/gr/grc/package.nix
new file mode 100644
index 000000000000..d5a7dc67a3e8
--- /dev/null
+++ b/pkgs/by-name/gr/grc/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "grc";
+  version = "1.13";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "garabik";
+    repo = "grc";
+    rev = "v${version}";
+    sha256 = "1h0h88h484a9796hai0wasi1xmjxxhpyxgixn6fgdyc5h69gv8nl";
+  };
+
+  postPatch = ''
+    for f in grc grcat; do
+      substituteInPlace $f \
+        --replace /usr/local/ $out/
+    done
+
+    # Support for absolute store paths.
+    substituteInPlace grc.conf \
+      --replace "^([/\w\.]+\/)" "^([/\w\.\-]+\/)"
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  installPhase = ''
+    runHook preInstall
+
+    ./install.sh "$out" "$out"
+    installShellCompletion --zsh --name _grc _grc
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "http://kassiopeia.juls.savba.sk/~garabik/software/grc.html";
+    description = "Generic text colouriser";
+    longDescription = ''
+      Generic Colouriser is yet another colouriser (written in Python) for
+      beautifying your logfiles or output of commands.
+    '';
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      azahi
+      lovek323
+      peterhoeg
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "grc";
+  };
+}
diff --git a/pkgs/tools/misc/grc/default.nix b/pkgs/tools/misc/grc/default.nix
deleted file mode 100644
index d5a7dc67a3e8..000000000000
--- a/pkgs/tools/misc/grc/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "grc";
-  version = "1.13";
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "garabik";
-    repo = "grc";
-    rev = "v${version}";
-    sha256 = "1h0h88h484a9796hai0wasi1xmjxxhpyxgixn6fgdyc5h69gv8nl";
-  };
-
-  postPatch = ''
-    for f in grc grcat; do
-      substituteInPlace $f \
-        --replace /usr/local/ $out/
-    done
-
-    # Support for absolute store paths.
-    substituteInPlace grc.conf \
-      --replace "^([/\w\.]+\/)" "^([/\w\.\-]+\/)"
-  '';
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  installPhase = ''
-    runHook preInstall
-
-    ./install.sh "$out" "$out"
-    installShellCompletion --zsh --name _grc _grc
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "http://kassiopeia.juls.savba.sk/~garabik/software/grc.html";
-    description = "Generic text colouriser";
-    longDescription = ''
-      Generic Colouriser is yet another colouriser (written in Python) for
-      beautifying your logfiles or output of commands.
-    '';
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      azahi
-      lovek323
-      peterhoeg
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "grc";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbe645cdad36..7ac9c28a4466 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1721,8 +1721,6 @@ with pkgs;
 
   guglielmo = libsForQt5.callPackage ../applications/radio/guglielmo { };
 
-  grc = callPackage ../tools/misc/grc { };
-
   gremlin-console = callPackage ../applications/misc/gremlin-console {
     openjdk = openjdk11;
   };
