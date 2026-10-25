From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gbforth: drop
Date: Sun, 25 Oct 2026 14:18:55 +0000
Message-ID: <578815.patch.5a9d54e0701c@nixpkgs.nixlore.dev>
In-Reply-To: <578815@nixpkgs.nixlore.dev>
References: <578815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578815/commits/5a9d54e0701c1df866c185c516049193c52d58eb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gforth, which is stuck on the legacy pcre library removed in
NixOS 26.11.
---
 pkgs/by-name/gb/gbforth/package.nix | 68 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/gb/gbforth/package.nix

diff --git a/pkgs/by-name/gb/gbforth/package.nix b/pkgs/by-name/gb/gbforth/package.nix
deleted file mode 100644
index 9da7e3bf1969..000000000000
--- a/pkgs/by-name/gb/gbforth/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  gforth,
-  writableTmpDirAsHomeHook,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation {
-  pname = "gbforth";
-  version = "0-unstable-2025-10-08";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "ams-hackers";
-    repo = "gbforth";
-    rev = "39ec80520bf7bedf881eca01909cc9eeb7334a60";
-    hash = "sha256-3Zky+ZKA0FPhO1l5pFdmDQgdwvvO3QgPGsgVracY5xw=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/gbforth $out/bin
-    cp -r lib shared src gbforth.fs $out/share/gbforth/
-    makeWrapper ${gforth}/bin/gforth $out/bin/gbforth \
-      --set GBFORTH_PATH $out/share/gbforth/lib \
-      --add-flags $out/share/gbforth/gbforth.fs
-    runHook postInstall
-  '';
-
-  doInstallCheck = true;
-
-  nativeInstallCheckInputs = [
-    writableTmpDirAsHomeHook
-  ];
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/gbforth examples/simon/simon.fs
-    runHook postInstallCheck
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    homepage = "https://gbforth.org/";
-    description = "Forth-based Game Boy development kit";
-    mainProgram = "gbforth";
-    longDescription = ''
-      A Forth-based Game Boy development kit.
-      It features a Forth-based assembler, a cross-compiler with support for
-      lazy code generation and a library of useful words.
-    '';
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ fgaz ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 61d4f5512889..5d19cfefa260 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1007,6 +1007,7 @@ mapAliases {
   garmintools = throw "'garmintools' has been removed as it is unmaintained upstream."; # Added 2026-09-04
   gavrasm = throw "'gavrasm' has been removed. Use 'avra' instead."; # Added 2025-12-21
   gbdfed = throw "'gbdfed' has been removed, as it is unmaintained upstream and depends on GTK 2. Consider using 'fontforge' instead."; # Added 2026-05-22
+  gbforth = throw "'gbforth' has been removed because it transitively depends on the pcre library."; # Added 2026-10-25
   gcc9 = throw "gcc9 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
   gcc9Stdenv = throw "gcc9Stdenv has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
   gcc10 = throw "gcc10 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
