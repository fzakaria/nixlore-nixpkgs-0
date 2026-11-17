From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] surrealist: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:26 +0000
Message-ID: <589506.patch.8c5f6f359194@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/8c5f6f359194b491efe2fb1a4845b1859f2771fb
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/su/surrealist/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
index b47d8105e6ce..fa21a65216ff 100644
--- a/pkgs/by-name/su/surrealist/package.nix
+++ b/pkgs/by-name/su/surrealist/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
 
-      bun install --no-progress --frozen-lockfile --no-cache
+      bun install --cpu="*" --os="*" --libc="*" --no-progress --frozen-lockfile --no-cache
 
       runHook postBuild
     '';
@@ -93,13 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       runHook postInstall
     '';
-    outputHash =
-      {
-        x86_64-linux = "sha256-tZYIiWHaeryV/f9AFNknRZp8om0y8QH8RCxoqgmbR5g=";
-        aarch64-linux = "sha256-6nB8wcXIYR1WcYqZrNFl0Jfdz/Z3PttULQHsQcfAsOk=";
-      }
-      .${stdenv.hostPlatform.system}
-        or (throw "${finalAttrs.pname}: Platform ${stdenv.hostPlatform.system} is not packaged yet. Supported platforms: x86_64-linux, aarch64-linux.");
+    outputHash = "sha256-jNE7NiMM3w/mMeeFu7ABJKxee0KV64tYWDPCgD2LaTA=";
     outputHashMode = "recursive";
   };
 
