From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] obs-studio-plugins.obs-replay-source: 1.8.1 -> 1.8.1-unstable-2026-09-23
Date: Thu, 08 Oct 2026 17:27:33 +0000
Message-ID: <571804.patch.6818aa3d75b7@nixpkgs.nixlore.dev>
In-Reply-To: <571804@nixpkgs.nixlore.dev>
References: <571804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571804/commits/6818aa3d75b7a0fa9cb35dc2d3c8db6b9e60ee50
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-replay-source.nix     | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix b/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
index b5a14b8e8247..67e7c18c7d4a 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
@@ -6,20 +6,22 @@
   obs-studio,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "obs-replay-source";
-  version = "1.8.1";
+  version = "1.8.1-unstable-2026-09-23";
 
   src = fetchFromGitHub {
     owner = "exeldro";
     repo = "obs-replay-source";
-    rev = version;
-    sha256 = "sha256-+PSALDqHXPyR0J7YnLn3QgPN6eIoH3yTIm1Bp7Li8c8=";
+    rev = "842a48eaf74fdaa2a3236ba30c42cf574359970f";
+    hash = "sha256-ZIG+jkq7TiZ+d+bektimPRg4E0YQPUjpowotDJHuigQ=";
   };
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
   postInstall = ''
     rm -rf $out/obs-plugins $out/data
   '';
