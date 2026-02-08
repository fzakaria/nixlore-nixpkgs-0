From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] comodoro: 0.0.10 -> 0.1.2
Date: Sun, 08 Feb 2026 21:46:28 +0000
Message-ID: <488500.patch.057479475888@nixpkgs.nixlore.dev>
In-Reply-To: <488500@nixpkgs.nixlore.dev>
References: <488500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488500/commits/057479475888beae64d40127260b5621c5a4fc0e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/soywod/comodoro/compare/v0.0.10...v0.1.2

Changelog: https://github.com/soywod/comodoro/blob/v0.1.2/CHANGELOG.md
Signed-off-by: Dan Xin <davinci42.cn@gmail.com>
---
 pkgs/by-name/co/comodoro/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/comodoro/package.nix b/pkgs/by-name/co/comodoro/package.nix
index 1ab5f9f99035..0faa8a3a2192 100644
--- a/pkgs/by-name/co/comodoro/package.nix
+++ b/pkgs/by-name/co/comodoro/package.nix
@@ -11,21 +11,25 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "comodoro";
-  version = "0.0.10";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "soywod";
     repo = "comodoro";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Y9SuxqI8wvoF0+X6CLNDlSFCwlSU8R73NYF/LjACP18=";
+    hash = "sha256-FnNNJ6WHR8KCsW+1hPIYddxQlUvpPc+SRbaxAcdVEUk=";
   };
 
-  cargoHash = "sha256-HzutYDphJdhNJ/jwyA5KVYr6fIutf73rYzKxrzVki9k=";
+  cargoHash = "sha256-2Drty/dj9HCG86rPt4RgexU83vKMnGFETbOT11Puy/0=";
 
   nativeBuildInputs = lib.optional (installManPages || installShellCompletions) installShellFiles;
 
   buildNoDefaultFeatures = true;
-  buildFeatures = lib.optional withTcp "tcp";
+  buildFeatures = [
+    "hook-command"
+    "hook-notify"
+  ]
+  ++ lib.optional withTcp "tcp";
 
   postInstall =
     lib.optionalString installManPages ''
