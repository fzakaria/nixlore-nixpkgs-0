From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] appgate-sdp: switch from replace to replace-fail
Date: Sun, 03 May 2026 15:22:54 +0000
Message-ID: <516135.patch.37a6298dee3b@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/37a6298dee3bca4e3278fd65cedf7ab35640196d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appgate-sdp/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index baf8eca6ddf2..5476ec0945a5 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -130,21 +130,20 @@ stdenv.mkDerivation rec {
     cp -r $out/usr/share $out/share
 
     substituteInPlace $out/lib/systemd/system/appgate-dumb-resolver.service \
-        --replace "/opt/" "$out/opt/"
+        --replace-fail "/opt/" "$out/opt/"
 
     substituteInPlace $out/lib/systemd/system/appgatedriver.service \
-        --replace "/opt/" "$out/opt/" \
-        --replace "InaccessiblePaths=/mnt /srv /boot /media" "InaccessiblePaths=-/mnt -/srv -/boot -/media"
+        --replace-fail "/opt/" "$out/opt/" \
 
     substituteInPlace $out/lib/systemd/system/appgate-resolver.service \
-        --replace "/usr/sbin/dnsmasq" "${dnsmasq}/bin/dnsmasq" \
-        --replace "/opt/" "$out/opt/"
+        --replace-fail "/usr/sbin/dnsmasq" "${dnsmasq}/bin/dnsmasq" \
+        --replace-fail "/opt/" "$out/opt/"
 
     substituteInPlace $out/opt/appgate/linux/nm.py \
-        --replace "/usr/sbin/dnsmasq" "${dnsmasq}/bin/dnsmasq"
+        --replace-fail "/usr/sbin/dnsmasq" "${dnsmasq}/bin/dnsmasq"
 
     substituteInPlace $out/opt/appgate/linux/set_dns \
-        --replace "/etc/appgate.conf" "$out/etc/appgate.conf"
+        --replace-fail "/etc/appgate.conf" "$out/etc/appgate.conf"
 
     wrapProgram $out/opt/appgate/service/createdump \
         --set LD_LIBRARY_PATH "${lib.makeLibraryPath [ stdenv.cc.cc ]}"
