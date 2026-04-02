From: "Merikei" <73759842+Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] odafileconverter: fix .desktop file
Date: Thu, 02 Apr 2026 19:09:44 +0000
Message-ID: <506093.patch.362efc76fb9b@nixpkgs.nixlore.dev>
In-Reply-To: <506093@nixpkgs.nixlore.dev>
References: <506093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506093/commits/362efc76fb9bb3c710908602556489448fdb77fb
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odafileconverter/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/od/odafileconverter/package.nix b/pkgs/by-name/od/odafileconverter/package.nix
index f93fd4514f91..84685f856de9 100644
--- a/pkgs/by-name/od/odafileconverter/package.nix
+++ b/pkgs/by-name/od/odafileconverter/package.nix
@@ -56,6 +56,9 @@ stdenv.mkDerivation rec {
       echo "patching $file"
       patchelf --set-rpath '${rpath}' $file
     done
+
+    substituteInPlace $out/share/applications/ODAFileConverter_*.desktop \
+      --replace-fail '/usr/bin/ODAFileConverter' 'ODAFileConverter'
   '';
 
   meta = {
