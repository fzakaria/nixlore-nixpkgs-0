From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: Build rusty-v8 on big-parallel
Date: Mon, 27 Apr 2026 14:48:38 +0000
Message-ID: <514057.patch.b606761c748f@nixpkgs.nixlore.dev>
In-Reply-To: <514057@nixpkgs.nixlore.dev>
References: <514057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514057/commits/b606761c748fb05cfa7296256db01ffb2009fbbe
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the switch to building rusty-v8 from source and some hiccups with
test failures on Hydra, we have recurring timeouts on Hydra.

rusty-v8 is mostly busy compiling c/c++ code. That is highly
parallelizable, and that part is without any log output.
The solution against the timeouts and to speed things up is to build
rusty-v8 on big-parallel.

Builds on an older 32-core Intel CPU take 30 minutes, builds on the
default Hydra dual-core environments apparently and logically take
easily more than three hours.
---
 pkgs/by-name/de/deno/librusty_v8.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/deno/librusty_v8.nix b/pkgs/by-name/de/deno/librusty_v8.nix
index bb03c5ff2090..24f839daf75f 100644
--- a/pkgs/by-name/de/deno/librusty_v8.nix
+++ b/pkgs/by-name/de/deno/librusty_v8.nix
@@ -159,6 +159,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook postInstall
   '';
 
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = {
     description = "Rust bindings for the V8 JavaScript engine";
     homepage = "https://github.com/denoland/rusty_v8";
