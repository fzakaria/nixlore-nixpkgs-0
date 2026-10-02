From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git: don't set NO_SYS_POLL_H for musl
Date: Fri, 02 Oct 2026 15:02:42 +0000
Message-ID: <569476.patch.43321734fa5f@nixpkgs.nixlore.dev>
In-Reply-To: <569476@nixpkgs.nixlore.dev>
References: <569476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569476/commits/43321734fa5f3835e439a8e139ed7e59d54e9da5
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some testing implies this is no longer necessary, and we shouldn't be
setting build options we don't actually need.
---
 pkgs/by-name/gi/git/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index b7eee6cd8d82..c36ae49d4e76 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -261,10 +261,7 @@ stdenv.mkDerivation (finalAttrs: {
     "NO_INET_PTON="
   ]
   ++ (if stdenv.hostPlatform.isDarwin then [ "NO_APPLE_COMMON_CRYPTO=1" ] else [ "sysconfdir=/etc" ])
-  ++ lib.optionals stdenv.hostPlatform.isMusl [
-    "NO_SYS_POLL_H=1"
-    "NO_GETTEXT=YesPlease"
-  ]
+  ++ lib.optional stdenv.hostPlatform.isMusl "NO_GETTEXT=YesPlease"
   ++ lib.optional withpcre2 "USE_LIBPCRE2=1"
   ++ lib.optional (!nlsSupport) "NO_GETTEXT=1"
   # git-gui refuses to start with the version of tk distributed with
