From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] temurin-bin: enable strictDeps
Date: Wed, 28 Jan 2026 14:02:47 +0000
Message-ID: <484741.patch.ed80fbbb33b9@nixpkgs.nixlore.dev>
In-Reply-To: <484741@nixpkgs.nixlore.dev>
References: <484741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484741/commits/ed80fbbb33b906983ed221360aeed140deece2b2
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as recommended by
https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#strictdeps-var-stdenv-strictdeps
and in order to unblock the PR checks on #506356
---
 pkgs/development/compilers/temurin-bin/jdk-linux-base.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index 8fe6a9f59b3a..09f5c91bfa64 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -81,6 +81,8 @@ let
       makeWrapper
     ];
 
+    strictDeps = true;
+
     # See: https://github.com/NixOS/patchelf/issues/10
     dontStrip = 1;
 
