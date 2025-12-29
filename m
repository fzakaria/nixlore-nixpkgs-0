From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] bun.fetchDeps: rename Phases
Date: Mon, 29 Dec 2025 05:08:22 +0000
Message-ID: <474966.patch.baa506c9a6d7@nixpkgs.nixlore.dev>
In-Reply-To: <474966@nixpkgs.nixlore.dev>
References: <474966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474966/commits/baa506c9a6d782d8aa9d8362b12e1527639bfe85
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Phase rename:
  - the install Phase is now in the build Phase
  - the fixup Phase is now in the Install Phase
- simplify custom preBuild handing
---
 pkgs/by-name/bu/bun/hooks/default.nix | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
index c90c786f3184..a358126c177f 100644
--- a/pkgs/by-name/bu/bun/hooks/default.nix
+++ b/pkgs/by-name/bu/bun/hooks/default.nix
@@ -17,7 +17,6 @@
           lib.optionalString (args ? "pname" && args ? "version") "${args.pname}-${args.version}-"
           + "bun-deps.tar.gz",
         workspaces ? [ ],
-        preInstall ? "",
         installFlags ? [ ],
         os ? [
           "linux"
@@ -34,7 +33,6 @@
           "pname"
           "version"
           "workspaces"
-          "preInstall"
           "installFlags"
         ];
       in
@@ -52,14 +50,12 @@
           ]
           ++ args'.nativeBuildInputs or [ ];
 
-          installPhase =
-            args.installPhase or ''
-              runHook preInstall
-
+          buildPhase =
+            args.buildPhase or ''
               export HOME=$(mktemp -d)
               export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
 
-              ${preInstall}
+              runHook preBuild
 
               bun install \
                   --force \
@@ -70,15 +66,16 @@
                   --ignore-scripts \
                   --frozen-lockfile
 
-              runHook postInstall
               # rewrite all symlinks to be relative
               symlinks -cr $BUN_INSTALL_CACHE_DIR
+
+              runHook postBuild
             '';
 
           # Build a reproducible tarball, per instructions at https://reproducible-builds.org/docs/archives/
-          fixupPhase =
-            args.fixupPhase or ''
-              runHook preFixup
+          installPhase =
+            args.installPhase or ''
+              runHook preInstall
 
               tar --sort=name \
                 --mtime="@$SOURCE_DATE_EPOCH" \
@@ -86,11 +83,11 @@
                 --pax-option=exthdr.name=%d/PaxHeaders/%f,delete=atime,delete=ctime \
                 -czf $out -C $BUN_INSTALL_CACHE_DIR .
 
-                runHook postFixup
+              runHook postInstall
             '';
 
           dontConfigure = args'.dontConfigure or true;
-          dontBuild = args'.dontBuild or true;
+          dontFixup = args'.dontFixup or true;
 
           inherit outputHash outputHashAlgo;
           outputHashMode = "recursive";
