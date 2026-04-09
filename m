From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alvr: add patch to make alvr work with steam bubblewrap
Date: Thu, 09 Apr 2026 19:33:14 +0000
Message-ID: <508409.patch.68200e0a0c83@nixpkgs.nixlore.dev>
In-Reply-To: <508409@nixpkgs.nixlore.dev>
References: <508409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508409/commits/68200e0a0c83cd3d11a699788146b0a600024c3e
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alvr/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index 6de02465903e..a09438ff79c0 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch,
   replaceVars,
   nix-update-script,
   pkg-config,
@@ -59,6 +60,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ffmpeg = lib.getDev ffmpeg_7;
       x264 = lib.getDev x264;
     })
+    (fetchpatch {
+      url = "https://github.com/alvr-org/ALVR/commit/12a238b9ac9d63438163ff82cbd689733558a1e4.patch";
+      hash = "sha256-yvIGjopXIwGXajs5/RlAo+eqfVNnXlomKy/VO/dL+gc=";
+    })
   ];
 
   postPatch = ''
