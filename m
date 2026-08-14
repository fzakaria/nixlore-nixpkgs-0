From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] metals: check both wrappers at build time
Date: Fri, 14 Aug 2026 21:08:04 +0000
Message-ID: <552786.patch.9e2be8e6531d@nixpkgs.nixlore.dev>
In-Reply-To: <552786@nixpkgs.nixlore.dev>
References: <552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552786/commits/9e2be8e6531de465555e61b55f79d75b94cd1a6b
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing ran either wrapper, so a classpath or main-class mistake would
only have surfaced when someone started an editor.

testers.testVersion covers metals alone, since it runs meta.mainProgram,
so metals-mcp needs the install check to be exercised at all.

`metals --version` reaches repo1.maven.org to list the Scala versions it
supports. It tolerates being offline -- the version line still prints and
the exit code stays 0 -- which is what makes it usable in the sandbox,
and this check is what will catch it if that stops being true.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/me/metals/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index b5ae05b864ab..ef4bdd5b6f99 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -45,6 +45,19 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstall
     '';
 
+  # --version reaches repo1.maven.org to list the Scala versions it supports,
+  # but tolerates being offline: the version line still prints and the exit
+  # code stays 0, which is what makes this safe inside the sandbox.
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/metals --version | grep -q "${finalAttrs.version}"
+    $out/bin/metals-mcp --version | grep -q "${finalAttrs.version}"
+
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = {
     command = lib.getExe (callPackage ./update.nix { });
     supportedFeatures = [ "commit" ];
