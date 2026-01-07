From: "Dominik Schrempf" <dominik.schrempf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Wed, 07 Jan 2026 08:22:53 +0000
Message-ID: <477666.patch.efb7f2ae1422@nixpkgs.nixlore.dev>
In-Reply-To: <477666@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666/commits/efb7f2ae14222a57f3615c44444e222134287655
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead, update upstream URL.
---
 .../editors/emacs/elisp-packages/melpa-packages.nix        | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index ea07981c16e4..cd304700ee5f 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1765,10 +1765,9 @@ let
           workgroups2 = ignoreCompilationError super.workgroups2; # elisp error
 
           ws-butler = super.ws-butler.overrideAttrs (old: {
-            # work around https://github.com/NixOS/nixpkgs/issues/436534
-            src = pkgs.fetchFromSavannah {
-              repo = "emacs/nongnu";
-              inherit (old.src) rev outputHash outputHashAlgo;
+            # TODO: Remove override when URL was updated in MELPA.
+            src = old.src.override {
+              url = "https://https.git.savannah.gnu.org/git/elpa/nongnu.git";
             };
           });
 
