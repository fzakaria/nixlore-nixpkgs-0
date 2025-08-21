From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] envoy: switch default WASM runtime to wasmtime
Date: Thu, 21 Aug 2025 18:30:41 +0000
Message-ID: <435633.patch.f89b85d6d00c@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633/commits/f89b85d6d00c9764c6716d047522cb01cfa752ab
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wasmtime is better maintained than WAMR (although they're both under the
Bytecode Alliance umbrella), and tends to gain new features faster.

Fixes #425065... ish, although it doesn't really solve the overall
problem of needing a repin if you change which WASM runtime you want.
---
 pkgs/by-name/en/envoy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 72fc9fb8effa..327af100c23f 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -26,7 +26,7 @@
   git,
 
   # v8 (upstream default), wavm, wamr, wasmtime, disabled
-  wasmRuntime ? "wamr",
+  wasmRuntime ? "wasmtime",
 
   # Allows overriding the deps hash used for building - you will likely need to
   # set this if you have changed the 'wasmRuntime' setting.
@@ -50,8 +50,8 @@ let
       depsHash
     else
       {
-        x86_64-linux = "sha256-E6yUSd00ngmjaMds+9UVZLtcYhzeS8F9eSIkC1mZSps=";
-        aarch64-linux = "sha256-ivboOrV/uORKVHRL3685aopcElGvzsxgVcUmYsBwzXY=";
+        x86_64-linux = "sha256-t4Xv4UGYW5YU0kmv+1rdf2JvM1BYQyNWdtpz6Cdmxm4=";
+        aarch64-linux = "sha256-aIBnNGzc0hTdlTgRyJ7eLnWvHqZ5ywhqOM+mHfH3/18=";
       }
       .${stdenv.system} or (throw "unsupported system ${stdenv.system}");
 
