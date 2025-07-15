From: "Ian Kerins" <git@isk.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Reapply "emacs: disable native compilation on Darwin"
Date: Tue, 15 Jul 2025 20:15:08 +0000
Message-ID: <425558.patch.740a526cf5b7@nixpkgs.nixlore.dev>
In-Reply-To: <425558@nixpkgs.nixlore.dev>
References: <425558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425558/commits/740a526cf5b7189fdeab9c0d3b265ee558559d64
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b05ffc63b7e95fde20433ac6a7b4ef1712695d56.

What built locally worked, but what was distributed by nixpkgs still has
the duplicate RC paths problem. We need the real fix, in the linker:
https://github.com/reckenrode/ld64/pull/1

Ref: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-3075308751.
---
 pkgs/applications/editors/emacs/make-emacs.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index ac981809ca16..abb61a2a228c 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -67,7 +67,11 @@
   zlib,
 
   # Boolean flags
-  withNativeCompilation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+
+  # FIXME: Native compilation breaks build and runtime on macOS 15.4;
+  # see <https://github.com/NixOS/nixpkgs/issues/395169>.
+  withNativeCompilation ?
+    stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin,
   noGui ? false,
   srcRepo ? true,
   withAcl ? false,
