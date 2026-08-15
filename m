From: "Dzming Li" <i@dzming.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.telega: use MELPA rolling instead of stable
Date: Sat, 15 Aug 2026 03:12:54 +0000
Message-ID: <552866.patch.8e91f475fa33@nixpkgs.nixlore.dev>
In-Reply-To: <552866@nixpkgs.nixlore.dev>
References: <552866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552866/commits/8e91f475fa33143ae680840cd3515e0b152c5614
X-GitHub-Login: DzmingLi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Stable priority override introduced in #114251 now selects an
incompatible pair (telega 0.8.3 requires TDLib 1.8.0, nixpkgs provides
1.8.66), while the rolling snapshot supports 1.8.66. Follow the normal
MELPA rolling package instead.

Also propagate qrencode so telega's QR-code login flow works out of the
box.

Assisted-by: OpenAI Codex (GPT-5)
---
 .../editors/emacs/elisp-packages/melpa-packages.nix           | 1 +
 pkgs/top-level/emacs-packages.nix                             | 4 ----
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 0c6b2e3ed34b..3b751d53d1fb 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -489,6 +489,7 @@ let
               pkgs.zlib
             ];
             nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.pkg-config ];
+            propagatedUserEnvPkgs = old.propagatedUserEnvPkgs or [ ] ++ [ pkgs.qrencode ];
 
             postPatch = ''
               substituteInPlace telega-customize.el \
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index f2d8cb4d20eb..50136f53d9f8 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -147,10 +147,6 @@ lib.makeScope pkgs'.newScope (
         # EXWM is not tagged very often, prefer it from elpa devel.
         inherit (elpaDevelPackages) exwm;
 
-        # Telega uploads packages incompatible with stable tdlib to melpa
-        # Prefer the one from melpa stable
-        inherit (melpaStablePackages) telega;
-
       }
     )
   ) { }
