From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uutils-diffutils: add installCheckPhase
Date: Sat, 03 Jan 2026 13:57:53 +0000
Message-ID: <476602.patch.b87358b0a2d8@nixpkgs.nixlore.dev>
In-Reply-To: <476602@nixpkgs.nixlore.dev>
References: <476602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476602/commits/b87358b0a2d8f904eb2798534d8797c48ded7e35
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-diffutils/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/uu/uutils-diffutils/package.nix b/pkgs/by-name/uu/uutils-diffutils/package.nix
index 46eb979f6d15..0650e85b415a 100644
--- a/pkgs/by-name/uu/uutils-diffutils/package.nix
+++ b/pkgs/by-name/uu/uutils-diffutils/package.nix
@@ -30,6 +30,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ln -s $out/bin/diffutils $out/bin/diff
   '';
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/diffutils 2>/dev/null | head -1 | grep -F 'diffutils ${finalAttrs.version}'
+
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
