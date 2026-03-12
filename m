From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armitage: move icon to spec-compliant location
Date: Thu, 12 Mar 2026 01:14:57 +0000
Message-ID: <499108.patch.7232764d6156@nixpkgs.nixlore.dev>
In-Reply-To: <499108@nixpkgs.nixlore.dev>
References: <499108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499108/commits/7232764d615652c18a60a700f7f3f1a2bebdc9da
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/armitage/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/armitage/package.nix b/pkgs/by-name/ar/armitage/package.nix
index cfda2a98351b..bcf4f04496ee 100644
--- a/pkgs/by-name/ar/armitage/package.nix
+++ b/pkgs/by-name/ar/armitage/package.nix
@@ -120,7 +120,9 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       }"
 
-    install -Dm444 dist/unix/armitage-logo.png $out/share/pixmaps/armitage.png
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm444 dist/unix/armitage-logo.png $out/share/icons/hicolor/256x256/apps/armitage.png
+    ''}
     ${lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p "$out/Applications/Armitage.app/Contents/MacOS"
       mkdir -p "$out/Applications/Armitage.app/Contents/Resources"
