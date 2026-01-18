From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Sun, 18 Jan 2026 12:46:12 +0000
Message-ID: <480392.c3765254608@nixpkgs.nixlore.dev>
In-Reply-To: <480392@nixpkgs.nixlore.dev>
References: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392#issuecomment-3765254608
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Artturin for shedding more light on this subject!

> `python3.pkgs.wrapPython` isn't spliced because only top-level sets are spliced and that causes it to have the correct pythonHost
> 
> [#211340](https://github.com/NixOS/nixpkgs/issues/211340)

Just to clarify for others who might read this, we are talking about `python3.pkgs` not being spliced v.s `python3Packages`. In other words, the following:

```
nix why-depends --precise -f. pkgsCross.armv7l-hf-multiplatform.{fio,buildPackages.runtimeShellPackage.out}
```

shows dependence when the following diff is applied:

```diff
diff --git i/pkgs/by-name/fi/fio/package.nix w/pkgs/by-name/fi/fio/package.nix
index a5fd7b26072c..99774c4f714b 100644
--- i/pkgs/by-name/fi/fio/package.nix
+++ w/pkgs/by-name/fi/fio/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   libaio,
   pkg-config,
-  python3,
+  python3Packages,
   zlib,
   withGnuplot ? false,
   gnuplot,
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    python3
+    python3Packages.python
     zlib
   ]
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) libaio
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     makeWrapper
     pkg-config
-    python3.pkgs.wrapPython
+    python3Packages.wrapPython
   ];
 
   strictDeps = true;
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     substituteInPlace tools/plot/fio2gnuplot --replace /usr/share/fio $out/share/fio
   '';
 
-  pythonPath = [ python3.pkgs.six ];
+  pythonPath = [ python3Packages.six ];
 
   makeWrapperArgs = lib.optionals withGnuplot [
     "--prefix PATH : ${lib.makeBinPath [ gnuplot ]}"
```

I also bumped into this commit of yours:

https://github.com/NixOS/nixpkgs/commit/314d9b4fa7989682742bab60c8eab5a71cde088a

Which seems a bit more accurate then using `python3.pkgs`? What would you recommend?
