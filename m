From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slade: use Lua 5.5
Date: Mon, 05 Oct 2026 19:06:56 +0000
Message-ID: <570588.patch.f88356e803d0@nixpkgs.nixlore.dev>
In-Reply-To: <570588@nixpkgs.nixlore.dev>
References: <570588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570588/commits/f88356e803d042b037ff26bd8ab782a2b107297d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 in both the stable and unstable derivations instead of the
generic Lua 5.2 compatibility input. Both pinned sources vendor sol
bindings that explicitly accept Lua 5.5 and handle its three-argument
lua_newstate API.

Keep the interpreter-dependent build inputs behind a local lua alias;
custom interpreters can be supplied through the lua5_5 input.

https://github.com/sirjuddington/SLADE/blob/3.2.12/thirdparty/sol/sol.hpp#L2761
https://github.com/sirjuddington/SLADE/blob/3.2.12/thirdparty/sol/sol.hpp#L25681
https://github.com/sirjuddington/SLADE/blob/351fd983fa986423c1825c87128691c27e0817aa/thirdparty/sol/sol.hpp

Related to NixOS/nixpkgs#570322.

Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/sl/slade-unstable/package.nix | 6 +++++-
 pkgs/by-name/sl/slade/package.nix          | 6 +++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slade-unstable/package.nix b/pkgs/by-name/sl/slade-unstable/package.nix
index cc782203aa5d..7855ee121bea 100644
--- a/pkgs/by-name/sl/slade-unstable/package.nix
+++ b/pkgs/by-name/sl/slade-unstable/package.nix
@@ -13,13 +13,17 @@
   curl,
   ftgl,
   glew,
-  lua,
+  lua5_5,
   mpg123,
   wrapGAppsHook3,
   unstableGitUpdater,
   libwebp,
 }:
 
+let
+  lua = lua5_5;
+in
+
 stdenv.mkDerivation {
   pname = "slade";
   version = "3.2.12-unstable-2026-09-06";
diff --git a/pkgs/by-name/sl/slade/package.nix b/pkgs/by-name/sl/slade/package.nix
index 1e3d861d0f93..da8abf665cc8 100644
--- a/pkgs/by-name/sl/slade/package.nix
+++ b/pkgs/by-name/sl/slade/package.nix
@@ -13,12 +13,16 @@
   curl,
   ftgl,
   glew,
-  lua,
+  lua5_5,
   mpg123,
   wrapGAppsHook3,
   libwebp,
 }:
 
+let
+  lua = lua5_5;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "slade";
   version = "3.2.12";
