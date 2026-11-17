From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/27] goofcord: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:14 +0000
Message-ID: <589506.patch.0da5fef1ff82@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/0da5fef1ff8229b1a3af5317659f8ca53bbea399
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/go/goofcord/node-modules.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/go/goofcord/node-modules.nix b/pkgs/by-name/go/goofcord/node-modules.nix
index 9babac19aefe..6a8aa2382014 100644
--- a/pkgs/by-name/go/goofcord/node-modules.nix
+++ b/pkgs/by-name/go/goofcord/node-modules.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
     export npm_config_build_from_source=true
     export ELECTRON_SKIP_BINARY_DOWNLOAD=1
 
-    bun install \
+    bun install --cpu="*" --os="*" --libc="*" \
       --frozen-lockfile \
       --linker=hoisted \
       --no-progress
@@ -48,12 +48,7 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  outputHash =
-    {
-      x86_64-linux = "sha256-J26DRSUa/C7lvI8JFPQ92yj4zUVnD+SPkKwRQA9ITB8=";
-      aarch64-linux = "sha256-WIjcl//+OGB5J6Dp4Q2x24MA/cWqdtHYNwBBOgCD/tU=";
-    }
-    .${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
+  outputHash = "sha256-3oNOqvBwx/L6X5ILuJExkpP/59aS4+XpayBiXqfeqmU=";
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
 
