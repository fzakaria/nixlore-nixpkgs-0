From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-revision-control: rename from src to avoid confusion with common src attribute
Date: Thu, 04 Dec 2025 01:41:04 +0000
Message-ID: <467686.patch.c4c63f74ac1e@nixpkgs.nixlore.dev>
In-Reply-To: <467686@nixpkgs.nixlore.dev>
References: <467686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467686/commits/c4c63f74ac1eb5e4305f6bee856998520e074ab0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 26d59ef6281b64e565414e84bc9e1e7ba6ebdb4d)
---
 .../si/simple-revision-control/package.nix    | 68 +++++++++++++++++++
 pkgs/by-name/sr/src/package.nix               | 68 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 69 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/si/simple-revision-control/package.nix
 delete mode 100644 pkgs/by-name/sr/src/package.nix

diff --git a/pkgs/by-name/si/simple-revision-control/package.nix b/pkgs/by-name/si/simple-revision-control/package.nix
new file mode 100644
index 000000000000..915456f0aa17
--- /dev/null
+++ b/pkgs/by-name/si/simple-revision-control/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  asciidoc,
+  fetchFromGitLab,
+  git,
+  makeWrapper,
+  python3,
+  rcs,
+  asciidoctor,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "simple-revision-control";
+  version = "1.41";
+
+  src = fetchFromGitLab {
+    owner = "esr";
+    repo = "src";
+    tag = finalAttrs.version;
+    hash = "sha256-i5i6+RmQ/70ul2r/NC6xv/8sUP3+8mkQIDgyC1NrSrI=";
+  };
+
+  nativeBuildInputs = [
+    asciidoc
+    asciidoctor
+    makeWrapper
+  ];
+
+  buildInputs = [
+    git
+    python3
+    rcs
+  ];
+
+  strictDeps = true;
+
+  preConfigure = ''
+    patchShebangs .
+  '';
+
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/src \
+      --suffix PATH ":" "${rcs}/bin"
+  '';
+
+  meta = {
+    homepage = "http://www.catb.org/esr/src/";
+    description = "Simple single-file revision control";
+    longDescription = ''
+      SRC, acronym of Simple Revision Control, is RCS/SCCS reloaded with a
+      modern UI, designed to manage single-file solo projects kept more than one
+      to a directory. Use it for FAQs, ~/bin directories, config files, and the
+      like. Features integer sequential revision numbers, a command set that
+      will seem familiar to Subversion/Git/hg users, and no binary blobs
+      anywhere.
+    '';
+    changelog = "https://gitlab.com/esr/src/-/raw/${finalAttrs.version}/NEWS.adoc";
+    license = lib.licenses.bsd2;
+    mainProgram = "src";
+    maintainers = [ ];
+    inherit (python3.meta) platforms;
+  };
+})
diff --git a/pkgs/by-name/sr/src/package.nix b/pkgs/by-name/sr/src/package.nix
deleted file mode 100644
index 76c06b07cd9b..000000000000
--- a/pkgs/by-name/sr/src/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  asciidoc,
-  fetchFromGitLab,
-  git,
-  makeWrapper,
-  python3,
-  rcs,
-  asciidoctor,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "src";
-  version = "1.41";
-
-  src = fetchFromGitLab {
-    owner = "esr";
-    repo = "src";
-    tag = finalAttrs.version;
-    hash = "sha256-i5i6+RmQ/70ul2r/NC6xv/8sUP3+8mkQIDgyC1NrSrI=";
-  };
-
-  nativeBuildInputs = [
-    asciidoc
-    asciidoctor
-    makeWrapper
-  ];
-
-  buildInputs = [
-    git
-    python3
-    rcs
-  ];
-
-  strictDeps = true;
-
-  preConfigure = ''
-    patchShebangs .
-  '';
-
-  makeFlags = [
-    "prefix=${placeholder "out"}"
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/src \
-      --suffix PATH ":" "${rcs}/bin"
-  '';
-
-  meta = {
-    homepage = "http://www.catb.org/esr/src/";
-    description = "Simple single-file revision control";
-    longDescription = ''
-      SRC, acronym of Simple Revision Control, is RCS/SCCS reloaded with a
-      modern UI, designed to manage single-file solo projects kept more than one
-      to a directory. Use it for FAQs, ~/bin directories, config files, and the
-      like. Features integer sequential revision numbers, a command set that
-      will seem familiar to Subversion/Git/hg users, and no binary blobs
-      anywhere.
-    '';
-    changelog = "https://gitlab.com/esr/src/-/raw/${finalAttrs.version}/NEWS.adoc";
-    license = lib.licenses.bsd2;
-    mainProgram = "src";
-    maintainers = [ ];
-    inherit (python3.meta) platforms;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4f0448d2eddb..160f1b7d794c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1475,6 +1475,7 @@ mapAliases {
   spring = throw "spring has been removed, as it had been broken since 2023 (it was a game; maybe you’re thinking of spring-boot-cli?)"; # Added 2025-09-16
   springLobby = throw "springLobby has been removed, as it had been broken since 2023"; # Added 2025-09-16
   sqlbag = throw "sqlbag has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
+  src = throw "The \"src\" package has been renamed to \"simple-revision-control\". If you encounter this error and did not intend to use that package you may have a falsely constructed overlay."; # Added 2025-11-19
   ssm-agent = throw "'ssm-agent' has been renamed to/replaced by 'amazon-ssm-agent'"; # Converted to throw 2025-10-27
   stacer = throw "'stacer' has been removed because it was abandoned upstream and relied upon vulnerable software"; # Added 2025-11-08
   starpls-bin = throw "'starpls-bin' has been renamed to/replaced by 'starpls'"; # Converted to throw 2025-10-27
