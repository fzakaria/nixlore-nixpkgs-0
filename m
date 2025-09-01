From: "C4 Patino" <c4patino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docker-tools: added meta.mainProgram to dockerTools.streamLayeredImage
Date: Mon, 01 Sep 2025 23:34:48 +0000
Message-ID: <439374.patch.4af3e12ad151@nixpkgs.nixlore.dev>
In-Reply-To: <439374@nixpkgs.nixlore.dev>
References: <439374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439374/commits/4af3e12ad151d378ae7ff2c15c2cd61143fdb0ae
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows lib.getExe to be used on packages built with this utility.
---
 pkgs/build-support/docker/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index ecc7b410b54f..771af1ad114c 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -1224,10 +1224,14 @@ rec {
               # take images can know in advance how the image is supposed to be used.
               isExe = true;
             };
+            meta = {
+              mainProgram = "stream-${baseName}";
+            };
             nativeBuildInputs = [ makeWrapper ];
           }
           ''
-            makeWrapper $streamScript $out --add-flags $conf
+            mkdir -p $out/bin
+            makeWrapper $streamScript $out/bin/stream-${baseName} --add-flags $conf
           '';
     in
     result
