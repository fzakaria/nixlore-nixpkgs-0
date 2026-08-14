From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] metals: add passthru test
Date: Fri, 14 Aug 2026 21:08:05 +0000
Message-ID: <552786.patch.b125c12194c7@nixpkgs.nixlore.dev>
In-Reply-To: <552786@nixpkgs.nixlore.dev>
References: <552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552786/commits/b125c12194c7314d970eaec7f4c75e747eb4c55e
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gives nix-build -A metals.tests.version and nixpkgs-review something to
run, the way giter8, scalafmt and scala-cli already have. The defaults
are right here: the command is `metals --version` via mainProgram, and
the version is the one in this file.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/me/metals/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index ef4bdd5b6f99..30de2fc05220 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   setJavaClassPath,
   callPackage,
+  testers,
   extraJavaOpts ? "-XX:+UseG1GC -XX:+UseStringDeduplication -Xss4m -Xms100m",
 }:
 
@@ -63,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     supportedFeatures = [ "commit" ];
   };
 
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
   passthru.deps = stdenv.mkDerivation {
     name = "metals-deps-${finalAttrs.version}";
     buildCommand = ''
