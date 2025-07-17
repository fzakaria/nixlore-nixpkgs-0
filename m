From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] redmine: Pin Ruby to version 3.3
Date: Thu, 17 Jul 2025 22:09:58 +0000
Message-ID: <426224.patch.b496e6929fd7@nixpkgs.nixlore.dev>
In-Reply-To: <426224@nixpkgs.nixlore.dev>
References: <426224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426224/commits/b496e6929fd7d441fb62cf8cb9fd0345b8d83b7c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redmine only supports specific Ruby versions. So in order to not get any
surprises because the pointer of the Ruby package gets changed to
something unsupported, pin Redmine to the latest supported version (3.3).

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit fa38be47000d7266f7187d040c29fc67ce03c02a)
---
 pkgs/by-name/re/redmine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redmine/package.nix b/pkgs/by-name/re/redmine/package.nix
index 0237a82f975e..a2d683fc28ae 100644
--- a/pkgs/by-name/re/redmine/package.nix
+++ b/pkgs/by-name/re/redmine/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   bundlerEnv,
-  ruby,
+  ruby_3_3,
   makeWrapper,
   nixosTests,
 }:
@@ -13,7 +13,7 @@ let
   rubyEnv = bundlerEnv {
     name = "redmine-env-${version}";
 
-    inherit ruby;
+    inherit ruby_3_3;
     gemdir = ./.;
     groups = [
       "development"
