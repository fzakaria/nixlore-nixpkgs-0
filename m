From: "Marien Zwart" <marienz@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.evil-ghostel: use same source as ghostel
Date: Sat, 01 Aug 2026 11:31:43 +0000
Message-ID: <548053.patch.7fdcc23daa1e@nixpkgs.nixlore.dev>
In-Reply-To: <548053@nixpkgs.nixlore.dev>
References: <548053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548053/commits/7fdcc23daa1e56df9061638a8ae78aaf48cba5f2
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

evil-ghostel and ghostel are maintained in the same repository as
ghostel, and they are tightly coupled (evil-ghostel advices functions
internal to ghostel): it can break on version skew. Since ghostel is a
manual package, they do not automatically remain in sync in nixpkgs even
if they are in sync upstream.

Fix this by using the src from ghostel to build evil-ghostel.

The recipe used to build evil-ghostel is just
`:files ("extensions/evil-ghostel/evil-ghostel.el")`: it will probably
be sufficiently stable for this approach to work.

Fixes #544713.
---
 .../editors/emacs/elisp-packages/melpa-packages.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 66941ed76987..bb3d01ab8b5e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1174,6 +1174,9 @@ let
           # https://github.com/PythonNut/evil-easymotion/issues/74
           evil-easymotion = addPackageRequires super.evil-easymotion [ self.evil ];
 
+          # tightly coupled to ghostel (from manual-packages), use the same source
+          evil-ghostel = externalSrc super.evil-ghostel self.ghostel;
+
           evil-mu4e = addPackageRequires super.evil-mu4e [ self.mu4e ];
 
           # https://github.com/VanLaser/evil-nl-break-undo/issues/2
