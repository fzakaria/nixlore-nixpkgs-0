From: "Steven Merino" <115487425+yuuhikaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] structurizr-cli: set JAVA_HOME in wrapper
Date: Sat, 03 Oct 2026 17:41:03 +0000
Message-ID: <569902.patch.d1f1d4fc149e@nixpkgs.nixlore.dev>
In-Reply-To: <569902@nixpkgs.nixlore.dev>
References: <569902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569902/commits/d1f1d4fc149eac90cc44bb9a9a1ce3e57d159021
X-GitHub-Login: yuuhikaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Gradle-generated launcher script prefers $JAVA_HOME over PATH when
selecting a JVM, so the wrapper's `--prefix PATH` is ignored whenever the
user's environment already sets JAVA_HOME. If that points at a JDK older than
21, structurizr-cli fails to start:

  Error: LinkageError occurred while loading main class com.structurizr.cli.StructurizrCliApplication
          java.lang.UnsupportedClassVersionError: com/structurizr/cli/StructurizrCliApplication
          has been compiled by a more recent version of the Java Runtime
          (class file version 65.0), this version of the Java Runtime only
          recognizes class file versions up to 61.0

Nix builds do not inherit the user's environment, so versionCheckHook never
sees an ambient JAVA_HOME and the breakage does not surface at build time.

Setting JAVA_HOME explicitly makes the wrapper independent of the ambient
environment, as done for other JVM applications in Nixpkgs.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/st/structurizr-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/structurizr-cli/package.nix b/pkgs/by-name/st/structurizr-cli/package.nix
index 5db3e8af4252..56aae51b8796 100644
--- a/pkgs/by-name/st/structurizr-cli/package.nix
+++ b/pkgs/by-name/st/structurizr-cli/package.nix
@@ -93,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r build/install/structurizr-cli $out/lib/structurizr-cli
 
     makeBinaryWrapper $out/lib/structurizr-cli/bin/structurizr-cli $out/bin/structurizr-cli \
+      --set JAVA_HOME "${jre.home}" \
       --prefix PATH : "${
         lib.makeBinPath [
           coreutils
