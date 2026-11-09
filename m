From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buzz-cli: use system aws-lc
Date: Mon, 09 Nov 2026 22:56:47 +0000
Message-ID: <585760.patch.8c3522317dc3@nixpkgs.nixlore.dev>
In-Reply-To: <585760@nixpkgs.nixlore.dev>
References: <585760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585760/commits/8c3522317dc36103aaf27c68c89f996e167f9752
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bu/buzz-cli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bu/buzz-cli/package.nix b/pkgs/by-name/bu/buzz-cli/package.nix
index 0f4596c6d5b1..8947a12113a0 100644
--- a/pkgs/by-name/bu/buzz-cli/package.nix
+++ b/pkgs/by-name/bu/buzz-cli/package.nix
@@ -1,8 +1,10 @@
 {
+  aws-lc,
   cacert,
   fetchFromGitHub,
   lib,
   nix-update-script,
+  pkg-config,
   runCommand,
   rustPlatform,
   stdenv,
@@ -25,6 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   cargoHash = "sha256-UQ8qNqoeDwkwhmVZebi++gb2GP61dr1Zv2QU9mJ6KJ8=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ aws-lc ];
+
   cargoBuildFlags = [ "--package=buzz-cli" ];
   cargoTestFlags = [ "--package=buzz-cli" ];
 
