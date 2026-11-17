From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/27] equibop: fix Bun vendoring across platforms
Date: Tue, 17 Nov 2026 13:04:11 +0000
Message-ID: <589506.patch.61fab786de1f@nixpkgs.nixlore.dev>
In-Reply-To: <589506@nixpkgs.nixlore.dev>
References: <589506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589506/commits/61fab786de1f62ac3bd6a2e2ba02a7a61eaa6746
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install dependencies for every CPU, operating system and libc so the
vendored dependency tree is independent of the build platform.

Assisted-By: pi (gpt-6.1-sol)
---
 pkgs/by-name/eq/equibop/node-modules.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/eq/equibop/node-modules.nix b/pkgs/by-name/eq/equibop/node-modules.nix
index 4ae1a5fb6218..170285bfdb3d 100644
--- a/pkgs/by-name/eq/equibop/node-modules.nix
+++ b/pkgs/by-name/eq/equibop/node-modules.nix
@@ -29,7 +29,7 @@ stdenvNoCC.mkDerivation {
 
     export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
 
-    bun install \
+    bun install --cpu="*" --os="*" --libc="*" \
         --filter=equibop \
         --force \
         --frozen-lockfile \
@@ -48,13 +48,7 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  outputHash =
-    {
-      x86_64-linux = "sha256-Gtsy22jI9y6a8NB/bRR4j1z1PwFlfJPzIPznr7fLb8M=";
-      aarch64-linux = "sha256-LCmlxa6SZwex33c0zjR+cIIp2HdyHNtpZHoAfFKaR+Y=";
-    }
-    .${stdenvNoCC.hostPlatform.system}
-      or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
+  outputHash = "sha256-pemXG9vrOw8qiLalkq9LM/0pNUlGRhUsOQ+ajxkBVr0=";
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
 }
