From: "TANIGUCHI Masaya" <ta2gch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Revert "emacs: remove !noGui condition for withXwidgets"
Date: Tue, 19 Aug 2025 09:09:57 +0000
Message-ID: <434941.patch.f4acd158d7d2@nixpkgs.nixlore.dev>
In-Reply-To: <434941@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941/commits/f4acd158d7d2adc8b22236f98c3fab732989befd
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b20c6205719cf3d608947f6d15271641be559988.
---
 pkgs/applications/editors/emacs/make-emacs.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 5e47253e8909..c9b5762e5234 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -96,7 +96,8 @@
   withX ? !(stdenv.hostPlatform.isDarwin || noGui || withPgtk),
   withXinput2 ? withX,
   withXwidgets ?
-    (withGTK3 || withPgtk || withNS || variant == "macport")
+    !noGui
+    && (withGTK3 || withPgtk || withNS || variant == "macport")
     && (stdenv.hostPlatform.isDarwin || lib.versionOlder version "30"),
   # XXX: - upstream bug 66068 precludes newer versions of webkit2gtk (https://lists.gnu.org/archive/html/bug-gnu-emacs/2024-09/msg00695.html)
   # XXX: - Apple_SDK WebKit is compatible with Emacs.
