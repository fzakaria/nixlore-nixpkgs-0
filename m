From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] mkKops: add an updateScript constrained to the release series
Date: Sat, 17 Oct 2026 17:06:12 +0000
Message-ID: <575334.patch.917264cc9643@nixpkgs.nixlore.dev>
In-Reply-To: <575334@nixpkgs.nixlore.dev>
References: <575334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575334/commits/917264cc96432623d04abfe30f8df14ab0083fee
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-update rewrote the kops_1_33 block to 1.35.0 in #349947: it
looked at kops, found a newer upstream release and replaced the first
matching version string.

When an attribute has passthru.updateScript, nixpkgs-update skips its
own rewriters and runs maintainers/scripts/update.nix instead. Use
nix-update-script with a version regex derived from the major.minor of
the package version, so each attribute stays in its own series.

The filename override is needed because nix-update otherwise locates
the package in mkkops.nix, finds no version string there and silently
does nothing.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/applications/networking/cluster/kops/mkkops.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kops/mkkops.nix b/pkgs/applications/networking/cluster/kops/mkkops.nix
index 9d3dff3e7ebe..a8f5e582b6de 100644
--- a/pkgs/applications/networking/cluster/kops/mkkops.nix
+++ b/pkgs/applications/networking/cluster/kops/mkkops.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
   stdenv,
 }:
 lib.extendMkDerivation {
@@ -46,6 +47,13 @@ lib.extendMkDerivation {
 
       doCheck = false;
 
+      passthru.updateScript = nix-update-script {
+        extraArgs = [
+          "--version-regex=^v(${lib.escapeRegex (lib.versions.majorMinor version)}\\.[0-9]+)$"
+          "--override-filename=pkgs/applications/networking/cluster/kops/default.nix"
+        ];
+      };
+
       postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
         installShellCompletion --cmd kops \
           --bash <($GOPATH/bin/kops completion bash) \
