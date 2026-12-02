From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shellhub-agent: 0.25.1 -> 0.32.0
Date: Wed, 02 Dec 2026 00:35:53 +0000
Message-ID: <596356.patch.9438e2c1bfd5@nixpkgs.nixlore.dev>
In-Reply-To: <596356@nixpkgs.nixlore.dev>
References: <596356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596356/commits/9438e2c1bfd5a72afbc23f01fa0cec27530a4020
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shellhub-io/shellhub/releases/tag/v0.32.0
Diff: https://github.com/shellhub-io/shellhub/compare/v0.25.1...v0.32.0

Point the host mode exec tests to coreutils. They run /bin/true,
touch, seq and sleep, which the build sandbox does not have at those
paths.

Assisted-by: Claude Code (claude-opus-5-5)

(cherry picked from commit e5974dd7e37190c7e0cc64b5cb593659450a260e)
---
 pkgs/by-name/sh/shellhub-agent/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shellhub-agent/package.nix b/pkgs/by-name/sh/shellhub-agent/package.nix
index b60b3542817b..3cf2487ffcb7 100644
--- a/pkgs/by-name/sh/shellhub-agent/package.nix
+++ b/pkgs/by-name/sh/shellhub-agent/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildGoModule,
+  coreutils,
   fetchFromGitHub,
   nix-update-script,
   makeWrapper,
@@ -12,18 +13,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "shellhub-agent";
-  version = "0.25.1";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "shellhub-io";
     repo = "shellhub";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JN8taYPj8GOCeDw08c2fLZmQr4IACWum5whfycaG9go=";
+    hash = "sha256-gGWQ1hsDtdhhYhMnNwSABcdNpmaqL2oLQ3TsdOYZeHE=";
   };
 
   modRoot = "./agent";
 
-  vendorHash = "sha256-iuXGBYvcNK91RmbfKfMyiMbW4LmBpVI5oE8EEyP7jps=";
+  vendorHash = "sha256-yHN+o5W5ka5Wi1u33uht1r4y140QH7Bn/z2+Uc4G90Q=";
 
   ldflags = [
     "-s"
@@ -31,6 +32,14 @@ buildGoModule (finalAttrs: {
     "-X main.AgentVersion=v${finalAttrs.version}"
   ];
 
+  preCheck = ''
+    substituteInPlace server/modes/host/sessioner_native_test.go \
+      --replace-fail '"/bin/true"' '"${coreutils}/bin/true"' \
+      --replace-fail 'touch %s' '${coreutils}/bin/touch %s' \
+      --replace-fail '$(seq ' '$(${coreutils}/bin/seq ' \
+      --replace-fail 'do sleep ' 'do ${coreutils}/bin/sleep '
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
 
