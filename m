From: "nescias" <nescias@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: update pgtk assertion
Date: Fri, 24 Apr 2026 16:27:43 +0000
Message-ID: <513118.patch.c2952c30064f@nixpkgs.nixlore.dev>
In-Reply-To: <513118@nixpkgs.nixlore.dev>
References: <513118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513118/commits/c2952c30064f6aa810c8e727eb26b617e5081eb5
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`emacs.override { withToolkitScrollBars = false; withPgtk = true; }`
doesn't build.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/editors/emacs/make-emacs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 583ff9eb5f3b..329f77c32bfd 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -129,7 +129,7 @@ assert withAlsaLib -> stdenv.hostPlatform.isLinux;
 assert withGpm -> stdenv.hostPlatform.isLinux;
 assert withImageMagick -> (withX || withNS);
 assert withNS -> stdenv.hostPlatform.isDarwin && !(withX || variant == "macport");
-assert withPgtk -> withGTK3 && !withX;
+assert withPgtk -> withGTK3 && withToolkitScrollBars && !withX;
 assert withXwidgets -> !noGui && (withGTK3 || withPgtk || withNS || variant == "macport");
 # XXX: The upstream --with-xwidgets flag is enabled only when Emacs is built with GTK3 or with Cocoa (including the withNS and macport variant).
 
