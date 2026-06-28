From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: use jre_headless instead of jdk as runtime build input
Date: Sun, 28 Jun 2026 18:31:54 +0000
Message-ID: <536398.patch.643f4ccbbdfb@nixpkgs.nixlore.dev>
In-Reply-To: <536398@nixpkgs.nixlore.dev>
References: <536398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536398/commits/643f4ccbbdfb8b640b8f6a9c0eac0809ee823933
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix | 4 ++--
 pkgs/tools/typesetting/tex/texlive/default.nix               | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
index 80f2051d0ba7..8c438dc5b40b 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
@@ -6,7 +6,7 @@
 
   # script interpreters
   bash,
-  jdk,
+  jre_headless,
   perl,
   python3,
   ruby,
@@ -174,7 +174,7 @@ let
 
   # find interpreters for the script extensions found in tlpdb
   extToInput = {
-    jar = jdk;
+    jar = jre_headless;
     lua = texliveBinaries.luatex;
     py = python3;
     rb = ruby;
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 092d41f98e5e..43a962cb77b9 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -21,7 +21,7 @@
   ruby,
   perl,
   tk,
-  jdk,
+  jre_headless,
   bash,
   snobol4,
   coreutils,
@@ -202,7 +202,7 @@ let
       runCommand
       writeShellScript
       bash
-      jdk
+      jre_headless
       perl
       python3
       ruby
