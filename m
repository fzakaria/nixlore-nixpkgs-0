From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] base91: 0.3.2 -> 0.3.3
Date: Fri, 16 Oct 2026 05:51:13 +0000
Message-ID: <574715.patch.4dfbee4fcff1@nixpkgs.nixlore.dev>
In-Reply-To: <574715@nixpkgs.nixlore.dev>
References: <574715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574715/commits/4dfbee4fcff1174bfb61784da98328b9119bc6c2
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/douzebis/base91/blob/v0.3.3/CHANGELOG.md

No change to the command.  Packaging: the arguments only used by
passthru are grouped under a comment, and __structuredAttrs moves next
to pname and version.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ba/base91/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
index 0529cdc840e9..84f0072a4b05 100644
--- a/pkgs/by-name/ba/base91/package.nix
+++ b/pkgs/by-name/ba/base91/package.nix
@@ -5,26 +5,27 @@
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
+
+  # passthru
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "base91";
-  version = "0.3.2";
-
+  version = "0.3.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "douzebis";
     repo = "base91";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1v/kvv+IUoYmrs6MrBmnA4UYIRjN4KICW/Q0zaiiGq0=";
+    hash = "sha256-6rZ2eenDxQcAAi6CA8EejVwqQxlqlEsniBwjBRZytDw=";
   };
 
   cargoRoot = "rust";
   buildAndTestSubdir = "rust/base91-cli";
 
-  cargoHash = "sha256-5ubqTQQz0OBZoe3Ql/e1H5S1cL1EhYVabcZ9FkfQzao=";
+  cargoHash = "sha256-ytaZPSdttJaiK9aPPJ/CiFwxWJp61VYoL3e/1K+3dpE=";
 
   nativeBuildInputs = [ installShellFiles ];
 
