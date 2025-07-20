From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchFromSavannah: update url
Date: Sun, 20 Jul 2025 22:07:32 +0000
Message-ID: <427024.patch.7c2f6d5d41e5@nixpkgs.nixlore.dev>
In-Reply-To: <427024@nixpkgs.nixlore.dev>
References: <427024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427024/commits/7c2f6d5d41e5c65ad985412a9352fdc2c90e5be7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Savannah now uses mirror servers, so the link has to be updated
accordingly

https://lists.gnu.org/archive/html/savannah-users/2025-05/msg00002.html
---
 pkgs/build-support/fetchsavannah/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchsavannah/default.nix b/pkgs/build-support/fetchsavannah/default.nix
index a9d172382b8a..475f2bdb4fd1 100644
--- a/pkgs/build-support/fetchsavannah/default.nix
+++ b/pkgs/build-support/fetchsavannah/default.nix
@@ -19,9 +19,9 @@ lib.makeOverridable (
         let
           repo' = lib.last (lib.strings.splitString "/" repo); # support repo like emacs/elpa
         in
-        "https://git.savannah.gnu.org/cgit/${repo}.git/snapshot/${repo'}-${rev}.tar.gz";
-      meta.homepage = "https://git.savannah.gnu.org/cgit/${repo}.git/";
-      passthru.gitRepoUrl = "https://git.savannah.gnu.org/git/${repo}.git";
+        "https://cgit.git.savannah.gnu.org/cgit/${repo}.git/snapshot/${repo'}-${rev}.tar.gz";
+      meta.homepage = "https://cgit.git.savannah.gnu.org/cgit/${repo}.git/";
+      passthru.gitRepoUrl = "https://cgit.git.savannah.gnu.org/git/${repo}.git";
     }
     // removeAttrs args [
       "repo"
