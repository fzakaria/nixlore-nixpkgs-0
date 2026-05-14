From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qradiolink: move icon to spec-compliant location
Date: Thu, 14 May 2026 23:17:25 +0000
Message-ID: <520253.patch.e7a0324be03a@nixpkgs.nixlore.dev>
In-Reply-To: <520253@nixpkgs.nixlore.dev>
References: <520253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520253/commits/e7a0324be03a2c17dec0043efb5e7c889d3dad6e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qradiolink/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qr/qradiolink/package.nix b/pkgs/by-name/qr/qradiolink/package.nix
index 8849739115e6..bb674fbe6de1 100644
--- a/pkgs/by-name/qr/qradiolink/package.nix
+++ b/pkgs/by-name/qr/qradiolink/package.nix
@@ -44,9 +44,11 @@ gnuradio.pkgs.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
     install -Dm755 qradiolink -t $out/bin
     install -Dm644 qradiolink.desktop -t $out/share/applications
-    install -Dm644 src/res/icon.png $out/share/pixmaps/qradiolink.png
+    install -Dm644 src/res/icon.png $out/share/icons/hicolor/64x64/apps/qradiolink.png
+    runHook postInstall
   '';
 
   buildInputs = [
