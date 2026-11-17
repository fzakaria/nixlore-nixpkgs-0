From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] zerobyte: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:28 +0000
Message-ID: <589506.patch.312d0eaa6d41@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/312d0eaa6d411c63611a68852ede7741ef2e1258
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/ze/zerobyte/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zerobyte/package.nix b/pkgs/by-name/ze/zerobyte/package.nix
index 021cb5fd49d1..a31dd0b3d666 100644
--- a/pkgs/by-name/ze/zerobyte/package.nix
+++ b/pkgs/by-name/ze/zerobyte/package.nix
@@ -40,6 +40,7 @@ let
         bun install \
           --cpu="*" \
           --os="*" \
+          --libc="*" \
           --frozen-lockfile \
           --ignore-scripts \
           --no-progress
@@ -68,7 +69,7 @@ let
       # Required, otherwise the fixed-output derivation references store paths.
       dontFixup = true;
 
-      outputHash = "sha256-4MuYKmi4Vit50g5kUQhHuTTyz7aL73igFcD0yaLRckw=";
+      outputHash = "sha256-5y91ocK1+whyyEExnb9D58rq6RFCjL2g71etI+LXIsQ=";
       outputHashAlgo = "sha256";
       outputHashMode = "recursive";
     };
