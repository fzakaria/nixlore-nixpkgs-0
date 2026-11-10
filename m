From: "Rane Hebden" <rhebden@gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nono: fix build with system aws-lc
Date: Tue, 10 Nov 2026 06:34:18 +0000
Message-ID: <585941.patch.cbce36655e9e@nixpkgs.nixlore.dev>
In-Reply-To: <585941@nixpkgs.nixlore.dev>
References: <585941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585941/commits/cbce36655e9e8cb9a78442460417621886bbf1e4
X-GitHub-Login: ranehebden-gl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustPlatform.cargoSetupHook sets AWS_LC_SYS_USE_SYSTEM=1 since #537108.
nono depends on aws-lc-sys (nono-cli depends on aws-lc-rs directly), so
the build fails with "AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed
AWS-LC, but none was found". Add aws-lc to buildInputs, as goose-cli did
in #585196.

Fixes #585362

Assisted-by: OpenCode (Claude Sonnet 5.5)
---
 pkgs/by-name/no/nono/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
index 58409f5afff4..f9881f6cd195 100644
--- a/pkgs/by-name/no/nono/package.nix
+++ b/pkgs/by-name/no/nono/package.nix
@@ -6,6 +6,7 @@
 
   pkg-config,
 
+  aws-lc,
   dbus,
 
   installShellFiles,
@@ -34,6 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    # cargoSetupHook makes aws-lc-sys (via aws-lc-rs) link the system library
+    aws-lc
     dbus
   ];
 
