From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] millennium: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:20 +0000
Message-ID: <589506.patch.7ee05d7e74dc@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/7ee05d7e74dc0fa6ba8340996c9d3313962572fa
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/mi/millennium/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
index 61585b38893b..a09da4580d3a 100644
--- a/pkgs/by-name/mi/millennium/package.nix
+++ b/pkgs/by-name/mi/millennium/package.nix
@@ -70,11 +70,12 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
     buildPhase = ''
-      bun install  --frozen-lockfile \
+      bun install --frozen-lockfile \
         --ignore-scripts \
         --no-progress \
         --os="*" \
-        --cpu="*"
+        --cpu="*" \
+        --libc="*"
 
       (cd ttc && bun node_modules/.bin/rollup -c)
     '';
