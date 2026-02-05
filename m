From: "mood" <mood.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] herdr: add python3 to PATH for agent integration hooks
Date: Thu, 05 Feb 2026 16:52:40 +0000
Message-ID: <487343.patch.096da29b596d@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/096da29b596db5a040aec75d6c96366a4dcd86cd
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

herdr needs Python for the integration scripts that register agent
sessions, so that it can resume them when its server restarts.

https://github.com/herdrdev/herdr/issues/5348

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/he/herdr/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
index 64d8a6e80303..2dd518ccb939 100644
--- a/pkgs/by-name/he/herdr/package.nix
+++ b/pkgs/by-name/he/herdr/package.nix
@@ -7,10 +7,13 @@
   installAgentSkills,
   installShellFiles,
   libnotify,
+  makeBinaryWrapper,
+  python3Minimal,
   cctools,
   xcbuild,
   versionCheckHook,
   nix-update-script,
+  withPython ? true,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr";
@@ -39,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installAgentSkills
     installShellFiles
   ]
+  ++ lib.optional withPython makeBinaryWrapper
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cctools
     xcbuild
@@ -95,6 +99,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       install -d "$out/share/herdr"
       cp -r src/integration/assets "$out/share/herdr/integrations"
       find "$out/share/herdr/integrations" -name '*.test.ts' -delete
+    ''
+    # The agent integration hooks silently exit when python3 is not on PATH.
+    # They are written into $HOME by `herdr integration install`, so a store
+    # path substituted into them would dangle after an update and GC; wrap instead.
+    # https://github.com/herdrdev/herdr/issues/5348
+    + lib.optionalString withPython ''
+      wrapProgram "$out/bin/herdr" --suffix PATH : ${lib.makeBinPath [ python3Minimal ]}
     '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
