From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugs: fix the library build on Darwin
Date: Sat, 21 Nov 2026 01:00:57 +0000
Message-ID: <591107.patch.6bbb9b3abdf4@nixpkgs.nixlore.dev>
In-Reply-To: <591107@nixpkgs.nixlore.dev>
References: <591107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591107/commits/6bbb9b3abdf4b3a54e0b246e4e6b9152f99ae2a5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugs/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/by-name/hu/hugs/package.nix b/pkgs/by-name/hu/hugs/package.nix
index 55d06991fe32..c214d2c3c9ca 100644
--- a/pkgs/by-name/hu/hugs/package.nix
+++ b/pkgs/by-name/hu/hugs/package.nix
@@ -25,6 +25,14 @@ stdenv.mkDerivation {
 
   postUnpack = "find -type f -exec sed -i 's@/bin/cp@cp@' {} +";
 
+  # hsc2hs under Hugs runs a C compiler named gcc, which the Darwin stdenv
+  # does not have.  The library build then skips base, unix and network,
+  # and the installed Hugs has no Prelude.
+  postPatch = ''
+    substituteInPlace hsc2hs/Main.hs \
+      --replace-fail 'default_compiler = "gcc"' 'default_compiler = "cc"'
+  '';
+
   preConfigure = "unset STRIP";
 
   configureFlags = [
@@ -43,6 +51,28 @@ stdenv.mkDerivation {
     "--enable-pthreads" # build Hugs using POSIX threads C library
   ];
 
+  doInstallCheck = true;
+
+  # A library package that fails to build is skipped without failing the
+  # build, so load the Prelude and modules of base and unix that hsc2hs makes
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    cat > check.hs <<'EOF'
+    import System.CPUTime (getCPUTime)
+    import System.Posix.Files (fileExist)
+
+    main :: IO ()
+    main = do
+      t <- getCPUTime
+      e <- fileExist "check.hs"
+      print (sum [1 .. 10 :: Int], t >= 0, e)
+    EOF
+    [ "$($out/bin/runhugs check.hs)" = "(55,True,True)" ]
+
+    runHook postInstallCheck
+  '';
+
   meta = {
     mainProgram = "hugs";
     homepage = "https://www.haskell.org/hugs";
