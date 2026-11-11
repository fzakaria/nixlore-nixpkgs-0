From: "Reo Hitomi" <tommyrheo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golink: 1.0.0-unstable-2026-07-03 -> 1.0.0-unstable-2026-10-27
Date: Wed, 11 Nov 2026 05:44:27 +0000
Message-ID: <586567.patch.a3db57a65cdb@nixpkgs.nixlore.dev>
In-Reply-To: <586567@nixpkgs.nixlore.dev>
References: <586567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586567/commits/a3db57a65cdb216d1c38878bffc7b61c307867cd
X-GitHub-Login: RheoTommy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with the current Go toolchain, in the vendored
github.com/go-json-experiment/json:

    vendor/github.com/go-json-experiment/json/alias.go:618:21: undefined: json.SkipFunc
    vendor/github.com/go-json-experiment/json/alias.go:957:14: undefined: json.DiscardUnknownMembers

Upstream has updated Go and its dependencies since then, and the
current upstream HEAD builds.

Diff: https://github.com/tailscale/golink/compare/30223ca66c2dad29356b6266254e1bf4af921f28...d02fb073fd1cb92f034aee40f1d3c6c846fecff1

Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/by-name/go/golink/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/golink/package.nix b/pkgs/by-name/go/golink/package.nix
index 526cde434ce7..576539be5830 100644
--- a/pkgs/by-name/go/golink/package.nix
+++ b/pkgs/by-name/go/golink/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule {
   pname = "golink";
-  version = "1.0.0-unstable-2026-07-03";
+  version = "1.0.0-unstable-2026-10-27";
 
   src = fetchFromGitHub {
     owner = "tailscale";
     repo = "golink";
-    rev = "30223ca66c2dad29356b6266254e1bf4af921f28";
-    hash = "sha256-hp886p94NHA8u3021horHFf6tGa8x8gWdeNA1XnQZ6E=";
+    rev = "d02fb073fd1cb92f034aee40f1d3c6c846fecff1";
+    hash = "sha256-C0lov54z1bhkylLn/PnGV7kA/wq2c0cb+F4x2ZAJdgI=";
   };
 
-  vendorHash = "sha256-7Ykb2YPrHwwBrWuufFwGTT9mQFzIRkiBiNlLvqpr+wo=";
+  vendorHash = "sha256-eOQSpWazd6OoGxIKRfdzt/BG8LfnOPBoj2nTQD+FhOk=";
 
   overrideModAttrs = old: {
     # netdb.go allows /etc/protocols and /etc/services to not exist and happily proceeds, but it panic()s if they exist but return permission denied.
