From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] powerstation: remove dbus test service
Date: Tue, 18 Nov 2025 22:31:06 +0000
Message-ID: <463021.patch.453f2cab997f@nixpkgs.nixlore.dev>
In-Reply-To: <463021@nixpkgs.nixlore.dev>
References: <463021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463021/commits/453f2cab997f5241bc16d02b18a8a2d678cac893
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerstation/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/po/powerstation/package.nix b/pkgs/by-name/po/powerstation/package.nix
index e2e5d2000aa2..fc08949ecca4 100644
--- a/pkgs/by-name/po/powerstation/package.nix
+++ b/pkgs/by-name/po/powerstation/package.nix
@@ -34,6 +34,9 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     cp -r rootfs/usr/* $out/
+
+    # remove testing dbus service
+    rm $out/share/dbus-1/system-services/org.shadowblip.PowerStation.service
   '';
 
   meta = {
