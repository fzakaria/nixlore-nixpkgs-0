From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] emacs: replace magit with dash in withPackages test
Date: Thu, 23 Jul 2026 02:26:16 +0000
Message-ID: <544747.patch.5a97a90c3ba3@nixpkgs.nixlore.dev>
In-Reply-To: <544747@nixpkgs.nixlore.dev>
References: <544747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544747/commits/5a97a90c3ba3d87608ec660b20d8f6a33b12574a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dash takes less time to build and has a smaller closure size.
---
 .../editors/emacs/build-support/wrapper-test/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
index 6ba33006ce64..74780f8f2a7a 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
@@ -1,7 +1,6 @@
 {
   runCommand,
   emacs,
-  git,
 }:
 
 runCommand "test-emacs-withPackages-wrapper"
@@ -9,11 +8,10 @@ runCommand "test-emacs-withPackages-wrapper"
     nativeBuildInputs = [
       (emacs.pkgs.withPackages (
         epkgs: with epkgs; [
-          magit
+          dash
           flx-ido
         ]
       ))
-      git # needed by magit
     ];
     env = {
       # emulate a default NixOS env where INFOPATH is set like this (not ending with a ":")
@@ -21,15 +19,14 @@ runCommand "test-emacs-withPackages-wrapper"
     };
   }
   ''
-    emacs --batch --eval="(require 'magit)"
-
     emacs --batch --eval="(require 'flx-ido)"
     # transitive dependencies should be made available
     # https://github.com/NixOS/nixpkgs/issues/388829
     emacs --batch --eval="(require 'flx)"
 
+    emacs --batch --eval="(require 'dash)"
     # test that https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81105 is fixed or worked around
-    emacs --batch --eval='(progn (package-activate-all) (info "(magit)Top"))'
+    emacs --batch --eval='(progn (package-activate-all) (info "(dash)Top"))'
 
     touch $out
   ''
