From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs: replace `systemd` with `systemdLibs`
Date: Mon, 08 Sep 2025 19:35:50 +0000
Message-ID: <441282.patch.fb4f04214783@nixpkgs.nixlore.dev>
In-Reply-To: <441282@nixpkgs.nixlore.dev>
References: <441282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441282/commits/fb4f042147831e9fc362f9001d11c9ebc592a1d9
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/make-emacs.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 609af6c3ea39..523210b93b80 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -57,7 +57,7 @@
   sigtool,
   sqlite,
   replaceVars,
-  systemd,
+  systemdLibs,
   tree-sitter,
   texinfo,
   webkitgtk_4_0,
@@ -87,7 +87,7 @@
   withPgtk ? false,
   withSelinux ? stdenv.hostPlatform.isLinux,
   withSQLite3 ? true,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   withToolkitScrollBars ? true,
   withTreeSitter ? true,
   withWebP ? true,
@@ -321,7 +321,7 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
   ]
   ++ lib.optionals withSystemd [
-    systemd
+    systemdLibs
   ]
   ++ lib.optionals withTreeSitter [
     tree-sitter
