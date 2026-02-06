From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] various: fix pname misuse in meta.mainProgram
Date: Fri, 06 Feb 2026 14:42:54 +0000
Message-ID: <487638.patch.0f041b651e1a@nixpkgs.nixlore.dev>
In-Reply-To: <487638@nixpkgs.nixlore.dev>
References: <487638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487638/commits/0f041b651e1a65c94ceda95786ccc34c416ae338
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chrysalis/package.nix               | 4 ++--
 pkgs/by-name/do/documenso/package.nix               | 2 +-
 pkgs/by-name/ex/expresslrs-configurator/package.nix | 2 +-
 pkgs/by-name/ma/marksman/package.nix                | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/chrysalis/package.nix b/pkgs/by-name/ch/chrysalis/package.nix
index f482e0b54145..8b4c30b8e65e 100644
--- a/pkgs/by-name/ch/chrysalis/package.nix
+++ b/pkgs/by-name/ch/chrysalis/package.nix
@@ -48,8 +48,8 @@ appimageTools.wrapType2 {
       nshalman
     ];
     platforms = [ "x86_64-linux" ];
-    # buildFHSEnv will create a symlink in $out/bin/${pname}
-    mainProgram = pname;
+    # buildFHSEnv will create a symlink in $out/bin/chrysalis
+    mainProgram = "chrysalis";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/do/documenso/package.nix b/pkgs/by-name/do/documenso/package.nix
index 7d2f14d63774..53b1e95fd145 100644
--- a/pkgs/by-name/do/documenso/package.nix
+++ b/pkgs/by-name/do/documenso/package.nix
@@ -121,6 +121,6 @@ buildNpmPackage {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ happysalada ];
     platforms = lib.platforms.unix;
-    mainProgram = pname;
+    mainProgram = "documenso";
   };
 }
diff --git a/pkgs/by-name/ex/expresslrs-configurator/package.nix b/pkgs/by-name/ex/expresslrs-configurator/package.nix
index 5115c5634862..4a63c931b5a8 100644
--- a/pkgs/by-name/ex/expresslrs-configurator/package.nix
+++ b/pkgs/by-name/ex/expresslrs-configurator/package.nix
@@ -82,6 +82,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ asamonik ];
-    mainProgram = pname;
+    mainProgram = "expresslrs-configurator";
   };
 }
diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
index f2acd86a7733..a5b25b933f03 100644
--- a/pkgs/by-name/ma/marksman/package.nix
+++ b/pkgs/by-name/ma/marksman/package.nix
@@ -62,6 +62,6 @@ buildDotnetModule (finalAttrs: {
       plusgut
     ];
     platforms = dotnet-sdk.meta.platforms;
-    mainProgram = pname;
+    mainProgram = "marksman";
   };
 })
