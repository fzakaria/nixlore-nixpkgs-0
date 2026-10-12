From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openjpeg: fetch patch for CVE-2026-6192
Date: Mon, 12 Oct 2026 10:47:52 +0000
Message-ID: <573146.patch.45b2c2789f88@nixpkgs.nixlore.dev>
In-Reply-To: <573146@nixpkgs.nixlore.dev>
References: <573146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573146/commits/45b2c2789f88529f614ea26eaae3d2d76a7a6547
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjpeg/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
index bce784c942d7..d26650ef43a5 100644
--- a/pkgs/by-name/op/openjpeg/package.nix
+++ b/pkgs/by-name/op/openjpeg/package.nix
@@ -49,6 +49,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-HSXGdpHUbwlYy5a+zKpcLo2d+b507Qf5nsaMghVBlZ8=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2026-6192.patch";
+      url = "https://github.com/uclouvain/openjpeg/commit/839936aa33eb8899bbbd80fda02796bb65068951.patch";
+      hash = "sha256-NrsLopVKMLdtr9HACK3Mdt+QjfpjpssjIC4tnaPCpMQ=";
+    })
+  ];
+
   outputs = [
     "out"
     "dev"
