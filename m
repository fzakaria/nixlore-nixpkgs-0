From: "wakitzinho" <236054335+wakitzinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] rufix: install desktop entry and icons
Date: Fri, 04 Dec 2026 13:34:25 +0000
Message-ID: <597505.patch.50420286ff18@nixpkgs.nixlore.dev>
In-Reply-To: <597505@nixpkgs.nixlore.dev>
References: <597505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597505/commits/50420286ff18ef76851eb5c484fe9fc30f489c79
X-GitHub-Login: wakitzinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufix/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ru/rufix/package.nix b/pkgs/by-name/ru/rufix/package.nix
index fa09bcd02306..ce6e85788ff3 100644
--- a/pkgs/by-name/ru/rufix/package.nix
+++ b/pkgs/by-name/ru/rufix/package.nix
@@ -52,6 +52,15 @@ rustPlatform.buildRustPackage {
 
   nativeCheckInputs = [ cdrtools p7zip wimlib dosfstools ];
 
+  postInstall = ''
+    install -Dm644 $src/packaging/appimage/rufix.desktop \
+      $out/share/applications/rufix.desktop
+    for size in 512 256 128 64 48 32; do
+      install -Dm644 $src/packaging/appimage/icons/rufix-$size.png \
+        $out/share/icons/hicolor/\${size}x\${size}/apps/rufix.png
+    done
+  '';
+
   meta = {
     description = "Linux Rufus-like bootable Windows USB creator with unattended setup studio";
     homepage = "https://github.com/LarpEnterprises/rufix";
