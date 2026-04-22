From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "qmk-udev-rules: 0.27.13 -> 0.1.20"
Date: Wed, 22 Apr 2026 19:48:30 +0000
Message-ID: <512501.patch.a5ce0f3b2fc5@nixpkgs.nixlore.dev>
In-Reply-To: <512501@nixpkgs.nixlore.dev>
References: <512501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512501/commits/a5ce0f3b2fc52535179a784e53b5eeb95a77dc98
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmk-udev-rules/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qm/qmk-udev-rules/package.nix b/pkgs/by-name/qm/qmk-udev-rules/package.nix
index dd9e920069a7..a724a0e1daf0 100644
--- a/pkgs/by-name/qm/qmk-udev-rules/package.nix
+++ b/pkgs/by-name/qm/qmk-udev-rules/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qmk-udev-rules";
-  version = "0.1.20";
+  version = "0.27.13";
 
   src = fetchFromGitHub {
     owner = "qmk";
-    repo = "qmk_udev";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-sxwvyMniEXTnmHEs8ldsBjwReKUT5FlqYxcUULV0cpI=";
+    repo = "qmk_firmware";
+    tag = finalAttrs.version;
+    hash = "sha256-Zs508OQ0RYCg0f9wqR+VXUmVvhP/jCA3piwRq2ZpR84=";
   };
 
   dontBuild = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -D 50-qmk.rules $out/lib/udev/rules.d/50-qmk.rules
+    install -D util/udev/50-qmk.rules $out/lib/udev/rules.d/50-qmk.rules
 
     runHook postInstall
   '';
