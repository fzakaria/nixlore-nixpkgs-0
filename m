From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mcp-server-filesystem: prune deps before install
Date: Wed, 21 Oct 2026 18:54:20 +0000
Message-ID: <576951.patch.8ba382be0210@nixpkgs.nixlore.dev>
In-Reply-To: <576951@nixpkgs.nixlore.dev>
References: <576951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576951/commits/8ba382be0210c72674f31a2fe1a079ca6d1ecb06
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~100mb on installation
---
 pkgs/by-name/mc/mcp-server-filesystem/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcp-server-filesystem/package.nix b/pkgs/by-name/mc/mcp-server-filesystem/package.nix
index 7bebe6053fc5..8a804811c819 100644
--- a/pkgs/by-name/mc/mcp-server-filesystem/package.nix
+++ b/pkgs/by-name/mc/mcp-server-filesystem/package.nix
@@ -19,6 +19,9 @@ buildNpmPackage (finalAttrs: {
 
   postPatch = ''
     yq -i '.compilerOptions.types = ["node"]' tsconfig.json
+    # Remove this since it fails during `npmInstallHook` otherwise
+    substituteInPlace src/filesystem/package.json \
+      --replace-fail "prepare" "dont-prepare"
   '';
 
   nativeBuildInputs = [
@@ -26,7 +29,6 @@ buildNpmPackage (finalAttrs: {
     typescript_7
   ];
 
-  dontNpmPrune = true;
   npmWorkspace = "src/filesystem";
   npmDepsHash = "sha256-psy1XH4DuZu2+tkHpe/bQw3R7uNr8nF5u/AFKoxJeTg=";
 
