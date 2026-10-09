From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: withBreakingChanges requires rustSupport
Date: Fri, 09 Oct 2026 09:53:46 +0000
Message-ID: <572076.patch.d3e1e9704790@nixpkgs.nixlore.dev>
In-Reply-To: <572076@nixpkgs.nixlore.dev>
References: <572076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572076/commits/d3e1e970479014ac4678f72ab3f01afa537320cb
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a check to ensure that, if the `withBreakingChanges` flag is true
when defining the `git` derivation, `rustSupport` is also true.

Currently, Git will build with its breaking changes build flag enabled
and with rust support disabled.  However, one of the breaking changes
that is planned for Git v3 is to require Rust support, so make our
`withBreakingChanges` flag enforce that requirement too.
---
 pkgs/by-name/gi/git/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 0356eed7243a..b84bf8a6c4d6 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -62,6 +62,7 @@
 assert osxkeychainSupport -> stdenv.hostPlatform.isDarwin;
 assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
+assert withBreakingChanges -> rustSupport;
 
 let
   version = "2.55.0";
