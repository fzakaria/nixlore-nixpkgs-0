From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joshuto: 0.9.9 -> 0.9.9-unstable-2026-10-26
Date: Sun, 06 Dec 2026 00:33:15 +0000
Message-ID: <598144.patch.9bab647367a9@nixpkgs.nixlore.dev>
In-Reply-To: <598144@nixpkgs.nixlore.dev>
References: <598144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598144/commits/9bab647367a980952a71c3e88d5cb0090d6a3971
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updating to unstable since upstream bumped the libgit2-sys crate, so we
can use the system-wide libgit2 library rather than the vendored one

(cherry picked from commit a8830fbba130242c8b4386fc806e5a5be707ce8f)
---
 pkgs/by-name/jo/joshuto/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/jo/joshuto/package.nix b/pkgs/by-name/jo/joshuto/package.nix
index ea66024582b2..74d98a71e4ea 100644
--- a/pkgs/by-name/jo/joshuto/package.nix
+++ b/pkgs/by-name/jo/joshuto/package.nix
@@ -4,22 +4,29 @@
   fetchFromGitHub,
   installShellFiles,
   stdenv,
+  pkg-config,
+  libgit2,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "joshuto";
-  version = "0.9.9";
+  version = "0.9.9-unstable-2026-10-26";
 
   src = fetchFromGitHub {
     owner = "kamiyaa";
     repo = "joshuto";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-hfu3Verbrq0to3I5/gX6ZhVr7ewjHNamzvaUcmcUIRU=";
+    rev = "7de543e4dfb84dbdeccd7b66bd563022f87d3f39";
+    hash = "sha256-Ff+P2yWGEL82oRdj0npol7wvHUpxtSs42LUUHR9Xa9I=";
   };
 
-  cargoHash = "sha256-K/++/NdOLSvhxQ8LBS+jnthCRJxScoOjWSp7pmfHVaQ=";
+  cargoHash = "sha256-TBFx2l/MliQYsntyaMwA/C0eyQwCqOJqw90hK5J8j+4=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  buildInputs = [ libgit2 ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd joshuto \
