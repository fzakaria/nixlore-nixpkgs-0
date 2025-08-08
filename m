From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git: re-enable a test and remove unneeded patch
Date: Fri, 08 Aug 2025 13:29:32 +0000
Message-ID: <432010.patch.d10d07d6a175@nixpkgs.nixlore.dev>
In-Reply-To: <432010@nixpkgs.nixlore.dev>
References: <432010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432010/commits/d10d07d6a17504fa407a062a3fac8d229471a39e
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-enables a test that now passes, and removes an unneeded patch that
was useful for testing at some point.
---
 pkgs/applications/version-management/git/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index cb34b54440c0..50de22322407 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -103,7 +103,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./docbook2texi.patch
     ./git-sh-i18n.patch
     ./git-send-email-honor-PATH.patch
-    ./installCheck-path.patch
   ]
   ++ lib.optionals withSsh [
     ./ssh-path.patch
@@ -474,9 +473,6 @@ stdenv.mkDerivation (finalAttrs: {
     disable_test t1301-shared-repo
     # /build/git-2.44.0/contrib/completion/git-completion.bash: line 452: compgen: command not found
     disable_test t9902-completion
-
-    # Our patched gettext never fallbacks
-    disable_test t0201-gettext-fallbacks
   ''
   + lib.optionalString (!sendEmailSupport) ''
     # Disable sendmail tests
