From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh: list completion scripts' licenses
Date: Sat, 05 Sep 2026 21:37:23 +0000
Message-ID: <560333.patch.76e65e6d7c3a@nixpkgs.nixlore.dev>
In-Reply-To: <560333@nixpkgs.nixlore.dev>
References: <560333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560333/commits/76e65e6d7c3aa017a0816738da9bc0fd923f2849
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The completion scripts for osc, zypper, qdbus and darcs are installed
with zsh but are licensed under the GPL.
---
 pkgs/by-name/zs/zsh/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
index 862f3bae856f..5230b94e23b5 100644
--- a/pkgs/by-name/zs/zsh/package.nix
+++ b/pkgs/by-name/zs/zsh/package.nix
@@ -140,7 +140,15 @@ stdenv.mkDerivation (finalAttrs: {
       completion, shell functions (with autoloading), a history mechanism, and
       a host of other features.
     '';
-    license = lib.licenses.mit-modern;
+    license = [
+      lib.licenses.mit-modern
+      # The upstream package includes some non-MIT-licensed third-party
+      # completion scripts, so we list those licenses here.
+      # Some of these scripts may be removed from future zsh releases:
+      # see https://www.zsh.org/mla/workers/2026/msg00725.html
+      lib.licenses.gpl2Only # _osc, _qdbus, _zypper
+      lib.licenses.gpl2Plus # _darcs
+    ];
     homepage = "https://www.zsh.org/";
     maintainers = with lib.maintainers; [
       pSub
