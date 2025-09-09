From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] audit: fix augenrules script
Date: Tue, 09 Sep 2025 16:45:31 +0000
Message-ID: <441506.patch.d54599d8e5e9@nixpkgs.nixlore.dev>
In-Reply-To: <441506@nixpkgs.nixlore.dev>
References: <441506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441506/commits/d54599d8e5e9dde1fecabd23c810f1b7b04a542c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audit/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index 4e7fd04acb84..617d1f30f6d0 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -11,6 +11,10 @@
   swig,
   libcap_ng,
   installShellFiles,
+  makeWrapper,
+  gawk,
+  gnugrep,
+  coreutils,
 
   enablePython ? !stdenv.hostPlatform.isStatic,
 
@@ -58,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     installShellFiles
+    makeWrapper
   ]
   ++ lib.optionals enablePython [
     python3Packages.python # for python3-config
@@ -109,6 +114,20 @@ stdenv.mkDerivation (finalAttrs: {
     installShellCompletion --bash init.d/audit.bash_completion
   '';
 
+  postFixup = ''
+    substituteInPlace $bin/bin/augenrules \
+      --replace-fail "/sbin/auditctl" "$bin/bin/auditctl" \
+      --replace-fail "/bin/ls" "ls"
+    wrapProgram $bin/bin/augenrules \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          gawk
+          gnugrep
+          coreutils
+        ]
+      }
+  '';
+
   enableParallelBuilding = true;
 
   passthru = {
