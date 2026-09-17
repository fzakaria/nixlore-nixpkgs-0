From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland-satellite: fix dropdown closing instantly
Date: Thu, 17 Sep 2026 16:16:47 +0000
Message-ID: <564273.patch.699acb09a6ce@nixpkgs.nixlore.dev>
In-Reply-To: <564273@nixpkgs.nixlore.dev>
References: <564273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564273/commits/699acb09a6ce2b55d5eee4af74dd9a0e1a8a3b99
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwayland-satellite/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
index 55440713e509..07750c76d116 100644
--- a/pkgs/by-name/xw/xwayland-satellite/package.nix
+++ b/pkgs/by-name/xw/xwayland-satellite/package.nix
@@ -9,6 +9,7 @@
   rustPlatform,
   libxcb-cursor,
   xwayland,
+  fetchpatch2,
   withSystemd ? true,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,6 +23,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-Mb7jpqnrcYCfNSItIkkHpuR3YxWFxPuIBfcwNKlRBkk=";
   };
 
+  patches = [
+    # fix steam dropdowns closing instantly and unity add component not focusing
+    # https://github.com/Supreeeme/xwayland-satellite/pull/494
+    (fetchpatch2 {
+      name = "fix-dropdowns-closing-instantly";
+      url = "https://github.com/Supreeeme/xwayland-satellite/commit/add2795134593faafce60e404a0a75df68e9ee0c.diff?full_index=1";
+      hash = "sha256-6QOZsE4/OoYjzNlzkzMmx6d9rcuh66AHjTBUqHnAWxU=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace resources/xwayland-satellite.service \
       --replace-fail '/usr/local/bin' "$out/bin"
