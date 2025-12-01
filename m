From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24: 24.11.0 -> 24.11.1
Date: Mon, 01 Dec 2025 22:06:22 +0000
Message-ID: <466960.patch.b15953f273bc@nixpkgs.nixlore.dev>
In-Reply-To: <466960@nixpkgs.nixlore.dev>
References: <466960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466960/commits/b15953f273bc6cf3cf5d4116292a8364df389f6b
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0729c944866a9e95ec78aeef68a5e4641a4e1a26)
---
 pkgs/development/web/nodejs/v24.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index edd134a55ca1..52f9e328a51e 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -17,8 +17,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "24.11.0";
-  sha256 = "cf9c906d46446471f955b1f2c6ace8a461501d82d27e1ae8595dcb3b0e2c312a";
+  version = "24.11.1";
+  sha256 = "ea4da35f1c9ca376ec6837e1e30cee30d491847fe152a3f0378dc1156d954bbd";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
@@ -53,6 +53,12 @@ buildNodejs {
 
       # TODO: newer GYP versions have been patched to be more compatible with Nix sandbox. We need
       # to adapt our patch to this newer version, see https://github.com/NixOS/nixpkgs/pull/434742.
+      (fetchpatch2 {
+        url = "https://github.com/nodejs/node/commit/223c5e105d39eed57dd023c3efb129bbde6f5bfb.patch?full_index=1";
+        hash = "sha256-LjRfU83TimLqM5HaWxZxxcKpRShmSaWBckAEILrMlRw=";
+        includes = [ "tools/gyp/pylib/gyp/xcode_emulation.py" ];
+        revert = true;
+      })
       (fetchpatch2 {
         url = "https://github.com/nodejs/node/commit/886e4b3b534a9f3ad2facbc99097419e06615900.patch?full_index=1";
         hash = "sha256-dg/wVkD3iFS7RNjmvMDGw+ONScEjynlkRXqVxdF45TM=";
