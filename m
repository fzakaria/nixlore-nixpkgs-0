From: "Asherah Connor" <ashe@kivikakk.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildRebar3: remove enableDebugInfo attr
Date: Mon, 18 Aug 2025 11:51:18 +0000
Message-ID: <434713.patch.c81c8af1b976@nixpkgs.nixlore.dev>
In-Reply-To: <434713@nixpkgs.nixlore.dev>
References: <434713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434713/commits/c81c8af1b9767d3f97556eed272b45b863f0b585
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

debugInfoFlag is no longer referenced by anything, as of
aef59d88560e7985bb04be8f48efcc4653d5eea8.
---
 pkgs/development/beam-modules/build-rebar3.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
index f8a3d668da48..210235ee7349 100644
--- a/pkgs/development/beam-modules/build-rebar3.nix
+++ b/pkgs/development/beam-modules/build-rebar3.nix
@@ -21,13 +21,10 @@
   buildPhase ? null,
   configurePhase ? null,
   meta ? { },
-  enableDebugInfo ? false,
   ...
 }@attrs:
 
 let
-  debugInfoFlag = lib.optionalString (enableDebugInfo || erlang.debugInfo) "debug-info";
-
   rebar3 = rebar3WithPlugins {
     plugins = buildPlugins;
   };
