From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathmod: fix build with gcc16
Date: Wed, 11 Nov 2026 11:38:08 +0000
Message-ID: <586681.patch.2a5622c0bb7e@nixpkgs.nixlore.dev>
In-Reply-To: <586681@nixpkgs.nixlore.dev>
References: <586681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586681/commits/2a5622c0bb7ea26c647885b445fc3f0b326d6a48
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathmod/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ma/mathmod/package.nix b/pkgs/by-name/ma/mathmod/package.nix
index 42a07e274479..c510af6eb67b 100644
--- a/pkgs/by-name/ma/mathmod/package.nix
+++ b/pkgs/by-name/ma/mathmod/package.nix
@@ -25,6 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/parisolab/mathmod/commit/ddf9239f10fb0e07603297c06a23b7adeae8e323.patch";
       hash = "sha256-jB9y3xPwlcQYRQTnqcePjAZGycC1BpWhkT1GhgVJims=";
     })
+    (fetchpatch {
+      # gcc16 uses C++20 by default
+      # See: https://github.com/parisolab/mathmod/pull/293
+      name = "fix-c++20-lerp-conflict.patch";
+      url = "https://github.com/parisolab/mathmod/commit/4c0a610690a4e071c0cff31b5f3338baafd654aa.patch";
+      hash = "sha256-By+eoIUxMyVwVGX7gwX40mPlCXpVBWBBQ8xf2LaUs+c=";
+    })
   ];
 
   postPatch = ''
