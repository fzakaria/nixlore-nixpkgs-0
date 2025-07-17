From: "langsjo" <104687438+langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] evil-winrm: rename `env` used for `bundlerEnv` to `rubyEnv`
Date: Thu, 17 Jul 2025 21:19:20 +0000
Message-ID: <426211.patch.6eb742cb1e1a@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211/commits/6eb742cb1e1a747da6b299ae6006b5a48e82300d
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`env` is now only allowed to be an attribute set in `stdenv.mkDerivation`
---
 pkgs/by-name/ev/evil-winrm/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ev/evil-winrm/package.nix b/pkgs/by-name/ev/evil-winrm/package.nix
index e243c55a2e44..681f38d8bae7 100644
--- a/pkgs/by-name/ev/evil-winrm/package.nix
+++ b/pkgs/by-name/ev/evil-winrm/package.nix
@@ -6,7 +6,14 @@
   bundlerEnv,
   bundlerUpdateScript,
 }:
-
+let
+  rubyEnv = bundlerEnv {
+    name = "evil-winrm";
+    gemfile = ./Gemfile;
+    lockfile = ./Gemfile.lock;
+    gemset = ./gemset.nix;
+  };
+in
 stdenv.mkDerivation rec {
   pname = "evil-winrm";
   version = "3.5";
@@ -18,19 +25,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-8Lyo7BgypzrHMEcbYlxo/XWwOtBqs2tczYnc3+XEbeA=";
   };
 
-  env = bundlerEnv {
-    name = pname;
-    gemfile = ./Gemfile;
-    lockfile = ./Gemfile.lock;
-    gemset = ./gemset.nix;
-  };
-
   nativeBuildInputs = [
     makeWrapper
   ];
 
   buildInputs = [
-    env.wrappedRuby
+    rubyEnv.wrappedRuby
   ];
 
   installPhase = ''
