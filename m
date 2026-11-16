From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vulkan-loader: use meta.problems to clarify broken state
Date: Mon, 16 Nov 2026 16:28:57 +0000
Message-ID: <589085.patch.63bc2edf204f@nixpkgs.nixlore.dev>
In-Reply-To: <589085@nixpkgs.nixlore.dev>
References: <589085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589085/commits/63bc2edf204f822913c5a6d62725aac238d6cb24
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-loader/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulkan-loader/package.nix b/pkgs/by-name/vu/vulkan-loader/package.nix
index 4a914b6c8847..eccec548310f 100644
--- a/pkgs/by-name/vu/vulkan-loader/package.nix
+++ b/pkgs/by-name/vu/vulkan-loader/package.nix
@@ -83,7 +83,14 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix ++ lib.platforms.windows;
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.ralith ];
-    broken = finalAttrs.version != vulkan-headers.version;
+    problems = lib.optionalAttrs (finalAttrs.version != vulkan-headers.version) {
+      mismatched-headers = {
+        kind = "broken";
+        message = ''
+          vulkan-loader version ${finalAttrs.version} != vulkan-headers version ${vulkan-headers.version}
+        '';
+      };
+    };
     pkgConfigModules = [ "vulkan" ];
   };
 })
