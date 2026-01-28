From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] temurin-bin: enable __structuredAttrs
Date: Wed, 28 Jan 2026 14:02:48 +0000
Message-ID: <484741.patch.758586fdd2ba@nixpkgs.nixlore.dev>
In-Reply-To: <484741@nixpkgs.nixlore.dev>
References: <484741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484741/commits/758586fdd2ba82b08e85e84e0cef1339ec14c1b8
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as recommended by
https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#__structuredattrs-var-stdenv-__structuredattrs
and in order to unblock the PR checks on #506356
---
 pkgs/development/compilers/temurin-bin/jdk-linux-base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index 09f5c91bfa64..fa43110e9d25 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -82,6 +82,7 @@ let
     ];
 
     strictDeps = true;
+    __structuredAttrs = true;
 
     # See: https://github.com/NixOS/patchelf/issues/10
     dontStrip = 1;
