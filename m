From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.socialscan: use finalAttrs
Date: Sun, 05 Jul 2026 21:58:58 +0000
Message-ID: <538796.patch.97db29e2a837@nixpkgs.nixlore.dev>
In-Reply-To: <538796@nixpkgs.nixlore.dev>
References: <538796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538796/commits/97db29e2a837c4fccfab3e10f24bf0bfcc7aa34f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/socialscan/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/socialscan/default.nix b/pkgs/development/python-modules/socialscan/default.nix
index 332f648317c4..073553c1e196 100644
--- a/pkgs/development/python-modules/socialscan/default.nix
+++ b/pkgs/development/python-modules/socialscan/default.nix
@@ -8,7 +8,7 @@
   tqdm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "socialscan";
   version = "2.0.1";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "iojw";
     repo = "socialscan";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-4JJVhB6x1NGagtfzE03Jae2GOr25hh+4l7gQ23zc7Ck=";
   };
 
@@ -37,8 +37,8 @@ buildPythonPackage rec {
     description = "Python library and CLI for accurately querying username and email usage on online platforms";
     mainProgram = "socialscan";
     homepage = "https://github.com/iojw/socialscan";
-    changelog = "https://github.com/iojw/socialscan/releases/tag/v${version}";
+    changelog = "https://github.com/iojw/socialscan/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [ mpl20 ];
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
