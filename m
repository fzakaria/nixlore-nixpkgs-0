From: "Hyunggyu Jang" <murasakipurplez5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs-macport: enable librsvg for proper SVG rendering parity
Date: Sat, 27 Sep 2025 11:39:00 +0000
Message-ID: <446624.patch.8c6214375e47@nixpkgs.nixlore.dev>
In-Reply-To: <446624@nixpkgs.nixlore.dev>
References: <446624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446624/commits/8c6214375e47337d2f859e8299da352c365c0a17
X-GitHub-Login: HyunggyuJang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The macport variant was missing librsvg, so Emacs fell back to the built-in Elisp SVG renderer (no RSVG in system-configuration-features). Adding librsvg lets configure auto-enable RSVG (no explicit --with-rsvg needed), fixing broken/incomplete SVG rendering (see jdtsmith/emacs-mac#97).

Signed-off-by: Hyunggyu Jang <murasakipurplez5@gmail.com>
---
 pkgs/applications/editors/emacs/make-emacs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 523210b93b80..f1505d45f4f9 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -357,6 +357,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withNS [
     librsvg
+  ]
+  ++ lib.optionals (variant == "macport") [
+    librsvg
   ];
 
   # Emacs needs to find movemail at run time, see info (emacs) Movemail
