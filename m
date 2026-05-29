From: "Kevin Stone" <kevinastone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-policy-agent: fix broken tests due to file removals
Date: Fri, 29 May 2026 18:25:23 +0000
Message-ID: <525667.patch.3488dabf27b2@nixpkgs.nixlore.dev>
In-Reply-To: <525667@nixpkgs.nixlore.dev>
References: <525667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525667/commits/3488dabf27b2bb8bdc15482801eab122a37339d8
X-GitHub-Login: kevinastone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package has been broken on darwin since 2025-09 (v1.9.0):
https://hydra.nixos.org/build/329365116

with the error:
```
v1/server/compile_handler_test.go:43:50: undefined: fixture
v1/server/compile_handler_test.go:58:9: undefined: newFixtureWithStore
FAIL    github.com/open-policy-agent/opa/v1/server [build failed]
FAIL
```

When I tested removing these preCheck lines locally on my darwin machine, it was able to build
the originally removed tests/checks and the broken ones sucessfully.
---
 pkgs/by-name/op/open-policy-agent/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
index 13e3b8758f3b..7152f89cbd14 100644
--- a/pkgs/by-name/op/open-policy-agent/package.nix
+++ b/pkgs/by-name/op/open-policy-agent/package.nix
@@ -84,11 +84,6 @@ buildGoModule (finalAttrs: {
       getGoDirs() {
         go list ./... | grep -v -e e2e ${lib.optionalString stdenv.hostPlatform.isDarwin "-e wasm"}
       }
-    ''
-    # remove tests that have "too many open files"/"no space left on device" issues on darwin in hydra
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      rm v1/server/server_test.go
-      rm v1/server/server_bench_test.go
     '';
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
