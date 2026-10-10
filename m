From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stratisd: enable on all linux platforms
Date: Sat, 10 Oct 2026 13:23:54 +0000
Message-ID: <572487.patch.9bd637dbda19@nixpkgs.nixlore.dev>
In-Reply-To: <572487@nixpkgs.nixlore.dev>
References: <572487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572487/commits/9bd637dbda198a3a543ff2be67f7e3d06722324b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stratisd/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stratisd/package.nix b/pkgs/by-name/st/stratisd/package.nix
index afe225bcdc7d..1fee0e65f1cf 100644
--- a/pkgs/by-name/st/stratisd/package.nix
+++ b/pkgs/by-name/st/stratisd/package.nix
@@ -54,6 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail systemd-ask-password  "${systemd}/bin/systemd-ask-password" \
       --replace-fail sleep                 "${coreutils}/bin/sleep" \
       --replace-fail udevadm               "${systemd}/bin/udevadm"
+  ''
+  # without static-pie, ldd reports static binaries as "not a dynamic executable"
+  + lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
+    substituteInPlace Makefile \
+      --replace-fail 'grep --quiet --silent "statically linked"' 'grep --quiet --silent -e "statically linked" -e "not a dynamic executable"'
   '';
 
   strictDeps = true;
@@ -135,6 +140,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://stratis-storage.github.io";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ nickcao ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
