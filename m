From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] nixos/stratisroot: Drop systemd stage 1 assertion
Date: Mon, 19 Oct 2026 04:21:57 +0000
Message-ID: <575840.patch.c3988b472f24@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/c3988b472f2490e0138cb5506914f7ccb298a1cc
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stratisroot.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/system/boot/stratisroot.nix b/nixos/modules/system/boot/stratisroot.nix
index 07d21b846cc2..a9d1898ec66e 100644
--- a/nixos/modules/system/boot/stratisroot.nix
+++ b/nixos/modules/system/boot/stratisroot.nix
@@ -13,12 +13,6 @@ in
 {
   options = { };
   config = lib.mkIf (requiredStratisFilesystems != { }) {
-    assertions = [
-      {
-        assertion = config.boot.initrd.systemd.enable;
-        message = "stratis root fs requires systemd stage 1";
-      }
-    ];
     boot.initrd = {
       systemd = {
         storePaths = [
