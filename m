From: "Bram Duvigneau" <bram@bramd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brltty: Replace hardcoded path to /usr/bin/setfacl in new udev beeper rules
Date: Fri, 01 May 2026 11:45:42 +0000
Message-ID: <515390.patch.ad52c402b392@nixpkgs.nixlore.dev>
In-Reply-To: <515390@nixpkgs.nixlore.dev>
References: <515390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515390/commits/ad52c402b392bde9cf4b53530e4125a91a6df5d9
X-GitHub-Login: bramd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brltty/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
index 5555b279bc15..58e67756ba8f 100644
--- a/pkgs/by-name/br/brltty/package.nix
+++ b/pkgs/by-name/br/brltty/package.nix
@@ -121,7 +121,9 @@ stdenv.mkDerivation (finalAttrs: {
       sed "/^Environment=\"BRLTTY_EXECUTABLE_ARGUMENTS.*/a Environment=\"BRLTTY_EXECUTABLE_PATH=$out/bin/brltty\"" -i systemd/system/brltty@.service
       substituteInPlace systemd/system/brltty-device@.service \
         --replace '/usr/bin/true' '${coreutils}/bin/true'
-      substituteInPlace udev/rules.d/90-brltty-uinput.rules \
+      substituteInPlace udev/rules.d/90-brltty-beeper.rules \
+        --replace '/usr/bin/setfacl' '${acl}/bin/setfacl'
+       substituteInPlace udev/rules.d/90-brltty-uinput.rules \
         --replace '/usr/bin/setfacl' '${acl}/bin/setfacl'
       substituteInPlace udev/rules.d/90-brltty-hid.rules \
         --replace '/usr/bin/setfacl' '${acl}/bin/setfacl'
