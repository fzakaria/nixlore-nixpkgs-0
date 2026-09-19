From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyrd: move to by-name
Date: Sat, 19 Sep 2026 05:31:25 +0000
Message-ID: <564788.patch.ba84716b5176@nixpkgs.nixlore.dev>
In-Reply-To: <564788@nixpkgs.nixlore.dev>
References: <564788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564788/commits/ba84716b51766ddd15446ddb904ffec7fc99f75c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/wy/wyrd/package.nix | 66 ++++++++++++++++++++++++++++++++
 pkgs/tools/misc/wyrd/default.nix | 62 ------------------------------
 pkgs/top-level/all-packages.nix  |  4 --
 3 files changed, 66 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/wy/wyrd/package.nix
 delete mode 100644 pkgs/tools/misc/wyrd/default.nix

diff --git a/pkgs/by-name/wy/wyrd/package.nix b/pkgs/by-name/wy/wyrd/package.nix
new file mode 100644
index 000000000000..74a18994e075
--- /dev/null
+++ b/pkgs/by-name/wy/wyrd/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  makeWrapper,
+  ocaml-ng,
+  remind,
+}:
+
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wyrd";
+  version = "1.7.4";
+
+  src = fetchFromGitLab {
+    owner = "wyrd-calendar";
+    repo = "wyrd";
+    tag = finalAttrs.version;
+    hash = "sha256-9HCwc4yrBi0D+fv7vOPstxN1tqqNyGRgpkce1uLVxTg=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    ocamlPackages.findlib
+    ocamlPackages.ocaml
+    (lib.getBin ocamlPackages.odoc)
+  ];
+
+  buildInputs = [
+    ocamlPackages.camlp-streams
+    ocamlPackages.curses
+    ocamlPackages.yojson
+    remind
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/wyrd" \
+      --prefix PATH : "${lib.makeBinPath [ remind ]}"
+  '';
+
+  meta = {
+    description = "Text-based front-end to Remind";
+    longDescription = ''
+      Wyrd is a text-based front-end to Remind, a sophisticated
+      calendar and alarm program. Remind's power lies in its
+      programmability, and Wyrd does not hide this capability behind
+      flashy GUI dialogs. Rather, Wyrd is designed to make you more
+      efficient at editing your reminder files directly.
+    '';
+    homepage = "https://gitlab.com/wyrd-calendar/wyrd";
+    downloadPage = "https://gitlab.com/wyrd-calendar/wyrd";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.prikhi ];
+    platforms = lib.platforms.unix;
+    mainProgram = "wyrd";
+  };
+})
diff --git a/pkgs/tools/misc/wyrd/default.nix b/pkgs/tools/misc/wyrd/default.nix
deleted file mode 100644
index 47b47c339eb6..000000000000
--- a/pkgs/tools/misc/wyrd/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  makeWrapper,
-  ocamlPackages,
-  remind,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wyrd";
-  version = "1.7.4";
-
-  src = fetchFromGitLab {
-    owner = "wyrd-calendar";
-    repo = "wyrd";
-    tag = finalAttrs.version;
-    hash = "sha256-9HCwc4yrBi0D+fv7vOPstxN1tqqNyGRgpkce1uLVxTg=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    ocamlPackages.findlib
-    ocamlPackages.ocaml
-    (lib.getBin ocamlPackages.odoc)
-  ];
-
-  buildInputs = [
-    ocamlPackages.camlp-streams
-    ocamlPackages.curses
-    ocamlPackages.yojson
-    remind
-  ];
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  postInstall = ''
-    wrapProgram "$out/bin/wyrd" \
-      --prefix PATH : "${lib.makeBinPath [ remind ]}"
-  '';
-
-  meta = {
-    description = "Text-based front-end to Remind";
-    longDescription = ''
-      Wyrd is a text-based front-end to Remind, a sophisticated
-      calendar and alarm program. Remind's power lies in its
-      programmability, and Wyrd does not hide this capability behind
-      flashy GUI dialogs. Rather, Wyrd is designed to make you more
-      efficient at editing your reminder files directly.
-    '';
-    homepage = "https://gitlab.com/wyrd-calendar/wyrd";
-    downloadPage = "https://gitlab.com/wyrd-calendar/wyrd";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.prikhi ];
-    platforms = lib.platforms.unix;
-    mainProgram = "wyrd";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7822c324636a..30859f6dcad2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3002,10 +3002,6 @@ with pkgs;
   # https://github.com/NixOS/nixpkgs/issues/227327
   wafHook = waf.hook;
 
-  wyrd = callPackage ../tools/misc/wyrd {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   # A minimal xar is needed to break an infinite recursion between macfuse-stubs and xar.
   # It is also needed to reduce the amount of unnecessary stuff in the Darwin bootstrap.
   xarMinimal = callPackage ../by-name/xa/xar/package.nix { e2fsprogs = null; };
