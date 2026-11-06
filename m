From: "Marien Zwart" <marien.zwart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: backport loaddefs-gen fixes
Date: Fri, 06 Nov 2026 11:35:49 +0000
Message-ID: <583977.patch.e3c9f03e7cc4@nixpkgs.nixlore.dev>
In-Reply-To: <583977@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977/commits/e3c9f03e7cc44b143c5804f02e861ef0ededf345
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Emacs 31, loaddefs-gen does not handle macros that should be expanded
when used in autoload forms correctly if the file autoloads are
generated for is not on load-path. This problem can be triggered by
melpa2nix. An example affected package is `emacs.pkgs.typst-ts-mode`:

```
loaddefs-gen: loading file typst-ts-compile (for define-compilation-mode)
Warning (emacs): loaddefs-gen: load error
        (file-missing "Cannot open load file" "No such file or directory" "typst-ts-compile")
```

Compilation does not error out, but the resulting
typst-ts-mode-autoloads.el contains a call of `define-compilation-mode`:
that macro is not autoloaded, so the resulting autoloads file will fail
to load if compile.el is not loaded first.

Apply three upstream commits to loaddefs-gen that fix this (see
https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81819):

- loaddefs-gen-full-path.patch fixes the "not on load-path" problem
- loaddefs-gen-compressed-el.patch fixes a related problem where
  libraries bundled with Emacs do not load during autoload generation
  if the .el files are compressed, a problem the previous patch exposes
- loaddefs-gen-full-path-regression.patch fixes a regression in the
  first patch (a change to the signature of `make-autoload`)

With these applied, typst-ts-mode-autoloads.el contains the expansion of
`define-compilation-mode`, as intended.

These commits were not backported to the Emacs 31 branch upstream, but
apply cleanly (there have been no further changes to loaddefs-gen).
---
 pkgs/applications/editors/emacs/sources.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 6f542d489c2b..d93e5cd8aac6 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -126,6 +126,21 @@ in
         url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=abc802ee2eb0b1663349ddf22a461f8e54a383fb";
         hash = "sha256-ViRD4E27WDs7lLO6YPNroMo3Zq5/ASqMlmNtVI1V/Lo=";
       })
+      (fetchpatch {
+        name = "loaddefs-gen-compressed-el.patch";
+        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=47782e6b5bd81c837552de8291449cd53db80f6e";
+        hash = "sha256-U5pDIMoowrw0uO3w+HF0dQe0JV/H3hnRHd8+61swz30=";
+      })
+      (fetchpatch {
+        name = "loaddefs-gen-full-path.patch";
+        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=085e2d33a3a32649db6befded4ef658dc202fa1f";
+        hash = "sha256-UaGUCHqyQW8Kmq5UkxohL6lY4P/H7fxrG23jn9VX3dU=";
+      })
+      (fetchpatch {
+        name = "loaddefs-gen-full-path-regression.patch";
+        url = "https://cgit.git.savannah.gnu.org/cgit/emacs.git/patch/?id=008a667120408ac53c9690c0c4cb12dd94ff1138";
+        hash = "sha256-WV2GDOfd18/UXrfjr3eNWzXIHe66WUBvqgr8qOe59P8=";
+      })
     ];
   });
 
