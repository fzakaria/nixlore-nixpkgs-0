From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stakk: 2.6.0 -> 3.0.3
Date: Fri, 02 Oct 2026 12:42:05 +0000
Message-ID: <569435.patch.990e240f10b1@nixpkgs.nixlore.dev>
In-Reply-To: <569435@nixpkgs.nixlore.dev>
References: <569435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569435/commits/990e240f10b1988e22166c7cf407fba1376534f1
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add cacert to nativeCheckInputs. The forge::forgejo::transport tests
build a real reqwest client, which needs the system CA certificates.
The sandbox has none, so the tests fail with "No CA certificates were
loaded from the system". This made nixpkgs-update fail the
2.6.0 -> 3.0.1 update:
https://nixpkgs-update-logs.nixos.org/stakk/2026-09-25.log

Changelog: https://github.com/glennib/stakk/blob/v3.0.3/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/st/stakk/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stakk/package.nix b/pkgs/by-name/st/stakk/package.nix
index c82405865a4e..70be756252a0 100644
--- a/pkgs/by-name/st/stakk/package.nix
+++ b/pkgs/by-name/st/stakk/package.nix
@@ -2,24 +2,27 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  cacert,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stakk";
-  version = "2.6.0";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "glennib";
     repo = "stakk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bwk+Dwcf0QspJMk9fRFIHDIOaWuXib33ag/H0oqtZQ8=";
+    hash = "sha256-DG9OaavOpj69ZElCJ3JQcuvRgknPvbbHTGzFDi0xLzg=";
   };
 
-  cargoHash = "sha256-wIw2jWa+warQpMTPFYbKVHZal3qtam6H3TJRkvj+09Q=";
+  cargoHash = "sha256-STjpYoOVQDLHtgnwKAJ/xl+yqYNiYO5J/KRs1OBVkAg=";
 
   useNextest = true;
+  # The forgejo transport tests build a reqwest client, which needs a CA bundle.
+  nativeCheckInputs = [ cacert ];
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
