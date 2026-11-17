From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/27] filen-cli: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:12 +0000
Message-ID: <589506.patch.7fa8b6b31d26@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/7fa8b6b31d26baf228c9fa0f17281b04f9610365
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/fi/filen-cli/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fi/filen-cli/package.nix b/pkgs/by-name/fi/filen-cli/package.nix
index f49e06e0318c..292871967685 100644
--- a/pkgs/by-name/fi/filen-cli/package.nix
+++ b/pkgs/by-name/fi/filen-cli/package.nix
@@ -34,7 +34,7 @@ let
 
       export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
 
-      bun install \
+      bun install --cpu="*" --os="*" --libc="*" \
         --force \
         --frozen-lockfile \
         --ignore-scripts \
@@ -55,15 +55,7 @@ let
 
     dontFixup = true;
 
-    outputHash =
-      {
-        aarch64-darwin = "sha256-+nTCiCEXsEz7YqRZkHlP3CWL7e7OPdds33BTwfqTL5c=";
-        aarch64-linux = "sha256-uvL498mHFXwoZpeCwsup4Iyh4l5buVnqLRBMyGVRIlA=";
-        x86_64-linux = "sha256-Ky+ewpdd5nKvRzXwEAUgT7P/OW3v6fdb2r6SGxZ/JEc=";
-      }
-      .${stdenv.hostPlatform.system}
-        or (throw "${pname}: Platform ${stdenv.hostPlatform.system} is not packaged yet.");
-
+    outputHash = "sha256-Wcy9/D+unLXMwlQrK+7pqicPETUW2VqiVZxZl/dEuwY=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
