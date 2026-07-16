From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sidplayfp: Fix linking on Darwin
Date: Thu, 16 Jul 2026 22:00:33 +0000
Message-ID: <542725.patch.80c5335a9802@nixpkgs.nixlore.dev>
In-Reply-To: <542725@nixpkgs.nixlore.dev>
References: <542725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542725/commits/80c5335a98028db57cb0a44d11312b2527c9e146
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sidplayfp/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sidplayfp/package.nix b/pkgs/by-name/si/sidplayfp/package.nix
index 44937c6d1ebe..3b08fbb6b629 100644
--- a/pkgs/by-name/si/sidplayfp/package.nix
+++ b/pkgs/by-name/si/sidplayfp/package.nix
@@ -70,7 +70,11 @@ stdenv.mkDerivation (finalAttrs: {
           lib.optionals miniaudioNeedsPkgconfigs [
             "$(pkg-config --libs ${toString miniaudioPkgconfigs})"
           ]
-          ++ lib.optionals coreaudioSupport [ "-framework CoreAudio" ]
+          ++ lib.optionals coreaudioSupport [
+            "-framework CoreFoundation"
+            "-framework CoreAudio"
+            "-framework AudioToolbox"
+          ]
         )
       }"
   '';
