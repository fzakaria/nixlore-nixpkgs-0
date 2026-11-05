From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] knossosnet: install all icon sizes
Date: Thu, 05 Nov 2026 04:00:07 +0000
Message-ID: <583452.patch.80f143b61291@nixpkgs.nixlore.dev>
In-Reply-To: <583452@nixpkgs.nixlore.dev>
References: <583452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583452/commits/80f143b612914adec92a7bd9ee41938a8a4def47
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knossosnet/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index 438f6dde8bda..275e94ca608a 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -59,7 +59,10 @@ buildDotnetModule (finalAttrs: {
   ];
 
   postInstall = ''
-    install -Dm444 $src/packaging/linux/knossos-512.png $out/share/icons/hicolor/512x512/apps/knossos.png
+    for size in 48 64 96 128 256 512; do
+      install -Dm444 packaging/linux/knossos-$size.png \
+        $out/share/icons/hicolor/"$size"x"$size"/apps/knossos.png
+    done
   '';
 
   passthru.updateScript = nix-update-script { };
