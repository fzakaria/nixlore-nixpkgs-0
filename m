From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hivex: fix hivexget runtime dependencies
Date: Sat, 05 Sep 2026 12:01:14 +0000
Message-ID: <560196.patch.d05e3c02078b@nixpkgs.nixlore.dev>
In-Reply-To: <560196@nixpkgs.nixlore.dev>
References: <560196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560196/commits/d05e3c02078b780aeb5e945a76e21371848db5fe
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6 Astra)
---
 pkgs/by-name/hi/hivex/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/hi/hivex/package.nix b/pkgs/by-name/hi/hivex/package.nix
index 9fde1623738c..5cef21df44c6 100644
--- a/pkgs/by-name/hi/hivex/package.nix
+++ b/pkgs/by-name/hi/hivex/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   autoreconfHook,
   makeWrapper,
+  bash,
   perlPackages,
   ocamlPackages,
   libxml2,
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
     findlib
   ]);
   buildInputs = [
+    bash
     libxml2
   ]
   ++ (with perlPackages; [
@@ -50,6 +52,9 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   postInstall = ''
+    wrapProgram $out/bin/hivexget \
+        --prefix "PATH" : "$out/bin"
+
     wrapProgram $out/bin/hivexregedit \
         --set PERL5LIB "$out/${perlPackages.perl.libPrefix}" \
         --prefix "PATH" : "$out/bin"
@@ -58,6 +63,16 @@ stdenv.mkDerivation rec {
         --prefix "PATH" : "$out/bin"
   '';
 
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    test "$(PATH=/nonexistent "$out/bin/hivexget" images/special '\abcd_äöüß' 'abcd_äöüß')" = 0
+
+    runHook postInstallCheck
+  '';
+
   meta = {
     description = "Windows registry hive extraction library";
     license = lib.licenses.lgpl2Only;
