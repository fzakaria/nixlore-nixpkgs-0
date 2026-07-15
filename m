From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pico-sdk: update withSubmodules hash automatically
Date: Wed, 15 Jul 2026 02:07:39 +0000
Message-ID: <542034.patch.e1521ee42f94@nixpkgs.nixlore.dev>
In-Reply-To: <542034@nixpkgs.nixlore.dev>
References: <542034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542034/commits/e1521ee42f94ab76e07d381e43ab7b0293b2d6ae
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pico-sdk/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pico-sdk/package.nix b/pkgs/by-name/pi/pico-sdk/package.nix
index d90e00911536..7f6b66a1460b 100644
--- a/pkgs/by-name/pi/pico-sdk/package.nix
+++ b/pkgs/by-name/pi/pico-sdk/package.nix
@@ -50,7 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "tests.withSubmodules"
+      ];
+    };
     tests = {
       withSubmodules = pico-sdk.override { withSubmodules = true; };
     };
