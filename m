From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gonic: 0.22.0 -> 0.23.0
Date: Fri, 23 Oct 2026 10:03:02 +0000
Message-ID: <577740.patch.8e23b212b10b@nixpkgs.nixlore.dev>
In-Reply-To: <577740@nixpkgs.nixlore.dev>
References: <577740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577740/commits/8e23b212b10b48e8274c539b0600df59d7531741
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gonic/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/go/gonic/package.nix b/pkgs/by-name/go/gonic/package.nix
index 2031612ab521..292ea2a17133 100644
--- a/pkgs/by-name/go/gonic/package.nix
+++ b/pkgs/by-name/go/gonic/package.nix
@@ -1,12 +1,8 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   nixosTests,
-  pkg-config,
-  taglib,
-  zlib,
-
   # Disable on-the-fly transcoding,
   # removing the dependency on ffmpeg.
   # The server will (as of 0.11.0) gracefully fall back
@@ -21,17 +17,17 @@
   mpv,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "gonic";
-  version = "0.22.0";
+  version = "0.23.0";
   src = fetchFromGitHub {
     owner = "sentriz";
     repo = "gonic";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-I0+5mzybWc8NP3yfePFyHEsSTDfniYQjIaZpe4djGGM=";
+    sha256 = "sha256-yQu3NDBYuD/C0HtMF0ArSx+Im473mwRTREWlMOdLmf8=";
   };
 
-  vendorHash = "sha256-OynYgtqWNMyrUvysi9cNqL0nAfUXP8cOEx02lSP6E7E=";
+  vendorHash = "sha256-W/9BD/s+OUteXPIFm3ZJ+Eh+W6VfS8stgx98MLLk2ys=";
 
   # TODO(Profpatsch): write a test for transcoding support,
   # since it is prone to break
