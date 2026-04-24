From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: use Python 3.13
Date: Fri, 24 Apr 2026 03:19:04 +0000
Message-ID: <512977.patch.de72fdbbc1b6@nixpkgs.nixlore.dev>
In-Reply-To: <512977@nixpkgs.nixlore.dev>
References: <512977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512977/commits/de72fdbbc1b672f2bed639d84afc358f8ba229d6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/Aider-AI/aider/issues/3037 only
dependencies are an obstacle to Python 3.13 support, but our Python
package set fully supports Python 3.13.
The AUR package also uses Arch's default Python version.
---
 pkgs/by-name/ai/aider-chat/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 4384666fb541..a769e9f1b9fb 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  python312Packages,
+  python3Packages,
   fetchFromGitHub,
   fetchpatch,
   replaceVars,
@@ -12,9 +12,6 @@
 }:
 
 let
-  # dont support python 3.13 (Aider-AI/aider#3037)
-  python3Packages = python312Packages;
-
   aider-nltk-data = python3Packages.nltk.dataDir (d: [
     d.punkt-tab
     d.stopwords
