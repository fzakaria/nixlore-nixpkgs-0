From: "Mag1cByt3s" <ppeinecke@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] john: split out *2john scripts into john-data
Date: Wed, 20 May 2026 19:56:03 +0000
Message-ID: <522355.patch.00522f2a6fca@nixpkgs.nixlore.dev>
In-Reply-To: <522355@nixpkgs.nixlore.dev>
References: <522355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522355/commits/00522f2a6fcaad847ebe32470df25e97de58db1c
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stop installing the interpreted *.py / *.pl conversion scripts in the core
`john` package; they now live in the separate `john-data` package, keeping the
large python/perl runtime closure out of `john` (which now ships only the
binary and the compiled C helpers).

- Drop the python3Packages / perlPackages propagated closures and the
  wrapPython / makeWrapper machinery that only existed to wrap those scripts.
- Drop unused buildInputs (nss, nspr, libkrb5, re2) and the redundant explicit
  gcc; the C build uses $CC and none of these are referenced.
- Symlink etc/john/rules -> share/john/rules so john.conf's
  `.include <rules/*.rule>` directives resolve (e.g. --rules=best64).
- Add mag1cbyt3s as maintainer.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/jo/john/package.nix | 56 +++++++-------------------------
 1 file changed, 12 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index ffb0d96558b1..883419d84b16 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -4,24 +4,17 @@
   fetchFromGitHub,
   unstableGitUpdater,
   openssl,
-  nss,
-  nspr,
-  libkrb5,
   gmp,
   zlib,
   libpcap,
-  re2,
-  gcc,
-  python3Packages,
+  python3,
   perl,
-  perlPackages,
   withOpenCL ? true,
   opencl-headers,
   ocl-icd,
   # include non-free ClamAV unrar code
   enableUnfree ? false,
   replaceVars,
-  makeWrapper,
 }:
 
 stdenv.mkDerivation {
@@ -70,63 +63,37 @@ stdenv.mkDerivation {
 
   buildInputs = [
     openssl
-    nss
-    nspr
-    libkrb5
     gmp
     zlib
     libpcap
-    re2
   ]
   ++ lib.optionals withOpenCL [
     opencl-headers
     ocl-icd
   ];
   nativeBuildInputs = [
-    gcc
-    python3Packages.wrapPython
-    perl
-    makeWrapper
+    python3 # for opencl_generate_dynamic_loader.py
+    perl # detected by configure; gates the crypt(3) format
   ];
-  propagatedBuildInputs =
-    # For pcap2john.py
-    (with python3Packages; [
-      dpkt
-      scapy
-      lxml
-    ])
-    ++ (with perlPackages; [
-      # For pass_gen.pl
-      DigestMD4
-      DigestSHA1
-      GetoptLong
-      # For 7z2john.pl
-      CompressRawLzma
-      # For sha-dump.pl
-      perlldap
-    ]);
-  # TODO: Get dependencies for radius2john.pl and lion2john-alt.pl
 
   enableParallelBuilding = true;
 
   postInstall = ''
-    mkdir -p "$out/bin" "$out/etc/john" "$out/share/john" "$out/share/doc/john" "$out/share/john/rules" "$out/share/john/opencl" "$out/${perlPackages.perl.libPrefix}"
+    mkdir -p "$out/bin" "$out/etc/john" "$out/share/john" "$out/share/doc/john" "$out/share/john/rules" "$out/share/john/opencl"
+    # Install the john binary and the compiled C *2john helpers only. The
+    # interpreted *.py / *.pl conversion scripts are shipped separately in the
+    # `john-data` package, since they pull in a large python/perl closure.
     find -L ../run -mindepth 1 -maxdepth 1 -type f -executable \
+      ! -name '*.py' ! -name '*.pl' \
       -exec cp -d {} "$out/bin" \;
     cp -vt "$out/etc/john" ../run/*.conf
     cp -vt "$out/share/john" ../run/*.chr ../run/password.lst
     cp -vt "$out/share/john/rules" ../run/rules/*.rule
     cp -vt "$out/share/john/opencl" ../run/opencl/*.cl ../run/opencl/*.h
     cp -vLrt "$out/share/doc/john" ../doc/*
-    cp -vt "$out/${perlPackages.perl.libPrefix}" ../run/lib/*
-  '';
-
-  postFixup = ''
-    wrapPythonPrograms
-
-    for i in $out/bin/*.pl; do
-      wrapProgram "$i" --prefix PERL5LIB : "$PERL5LIB:$out/${perlPackages.perl.libPrefix}"
-    done
+    # john.conf has `.include <rules/foo.rule>` resolved against
+    # $out/etc/john; the actual rule files live under share/john.
+    ln -s "$out/share/john/rules" "$out/etc/john/rules"
   '';
 
   passthru.updateScript = unstableGitUpdater {
@@ -143,6 +110,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       cherrykitten
       therealhammer
+      mag1cbyt3s
     ];
     platforms = lib.platforms.unix;
   };
