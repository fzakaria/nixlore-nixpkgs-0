From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] stdenv/darwin: build `expand-response-params` with an unwrapped compiler
Date: Sat, 22 Nov 2025 01:41:16 +0000
Message-ID: <463900.patch.d474ba3a8316@nixpkgs.nixlore.dev>
In-Reply-To: <463900@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900/commits/d474ba3a83169a74f2c5435187f59b6d2a9caa72
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `expand-response-params` early in the bootstrap will allow the
custom wrappers (for `cc` and `bintools`) to be dropped.
---
 pkgs/stdenv/darwin/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 10dd30a2416f..3569978fbe31 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -415,6 +415,16 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         gnugrep = bootstrapTools;
         pbzx = bootstrapTools;
 
+        # Build expand-response-params with an unwrapped clang. This works because the SDK has headers and stubs,
+        # which is all that’s needed.
+        expand-response-params = super.expand-response-params.overrideAttrs (old: {
+          buildPhase = ''
+            CC=${bootstrapTools}/bin/clang
+            export SDKROOT=${self.apple-sdk.sdkroot}
+          ''
+          + old.buildPhase;
+        });
+
         jq = bootstrapTools;
 
         cctools = bootstrapTools // {
