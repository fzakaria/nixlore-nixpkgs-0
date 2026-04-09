From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rimgo: 1.2.6 -> 1.4.1
Date: Thu, 09 Apr 2026 21:57:21 +0000
Message-ID: <508452.patch.f80dc590e47a@nixpkgs.nixlore.dev>
In-Reply-To: <508452@nixpkgs.nixlore.dev>
References: <508452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508452/commits/f80dc590e47a5c657124f62de38e51bdd282dc38
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rimgo/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ri/rimgo/package.nix b/pkgs/by-name/ri/rimgo/package.nix
index 877abb1893e6..7900b47483aa 100644
--- a/pkgs/by-name/ri/rimgo/package.nix
+++ b/pkgs/by-name/ri/rimgo/package.nix
@@ -2,22 +2,23 @@
   lib,
   fetchFromCodeberg,
   buildGoModule,
-  tailwindcss_3,
+  tailwindcss_4,
+  nix-update-script,
 }:
 buildGoModule (finalAttrs: {
   pname = "rimgo";
-  version = "1.2.6";
+  version = "1.4.1";
 
   src = fetchFromCodeberg {
     owner = "rimgo";
     repo = "rimgo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PBzbCiRIDrtKH3j6jxmylPpwafR5qgRYDHgYP1m/+Ok=";
+    hash = "sha256-0P2+U4wXiFybpGzV7IB1DXZWC+qIdeQtR6mtiYrrih0=";
   };
 
-  vendorHash = "sha256-nk1Pl9K62RjmBUgTlbp3u6cCoiEwpUHavfT3Oy0iyGU=";
+  vendorHash = "sha256-unqml6T50BTBzYXXGcL4cc+q9qJJ9W2b2flPBPheBpk=";
 
-  nativeBuildInputs = [ tailwindcss_3 ];
+  nativeBuildInputs = [ tailwindcss_4 ];
 
   preBuild = ''
     tailwindcss -i static/tailwind.css -o static/app.css -m
@@ -29,6 +30,8 @@ buildGoModule (finalAttrs: {
     "-X codeberg.org/rimgo/rimgo/pages.VersionInfo=${finalAttrs.version}"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Alternative frontend for Imgur";
     homepage = "https://codeberg.org/rimgo/rimgo";
