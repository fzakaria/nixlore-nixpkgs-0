From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compressFirmwareZstd: enable __structuredAttrs and fix allowedRequisites
Date: Sat, 24 Jan 2026 23:52:16 +0000
Message-ID: <483503.patch.2bceeb45e516@nixpkgs.nixlore.dev>
In-Reply-To: <483503@nixpkgs.nixlore.dev>
References: <483503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483503/commits/2bceeb45e516fc6956714014c92ddfdafe4c9da3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/compress-firmware.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/compress-firmware.nix b/pkgs/build-support/kernel/compress-firmware.nix
index 5eadcc9df589..438b71ef32c7 100644
--- a/pkgs/build-support/kernel/compress-firmware.nix
+++ b/pkgs/build-support/kernel/compress-firmware.nix
@@ -24,7 +24,8 @@ let
     .${type} or (throw "Unsupported compressor type for firmware.");
 
   args = {
-    allowedRequisites = [ ];
+    outputChecks.out.allowedRequisites = [ "out" ];
+    __structuredAttrs = true;
     inherit (compressor) nativeBuildInputs;
   }
   // lib.optionalAttrs (firmware ? meta) { inherit (firmware) meta; };
