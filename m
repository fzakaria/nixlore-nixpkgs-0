From: "NeverBehave" <git@never.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowsocks-v2ray-plugin: 1.3.1 -> 1.3.2-unstable-2025-09-05
Date: Fri, 05 Sep 2025 04:30:20 +0000
Message-ID: <440317.patch.2e99f02952bb@nixpkgs.nixlore.dev>
In-Reply-To: <440317@nixpkgs.nixlore.dev>
References: <440317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440317/commits/2e99f02952bb8df7c37f9b441cb27c70e2fb8d0d
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sh/shadowsocks-v2ray-plugin/package.nix   | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix b/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix
index b1192385c714..0db84caedc3d 100644
--- a/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix
@@ -6,26 +6,25 @@
 
 buildGoModule rec {
   pname = "shadowsocks-v2ray-plugin";
-  version = "1.3.1";
-  # Version 1.3.2 has runtime failures with Go 1.19
-  # https://github.com/NixOS/nixpkgs/issues/219343
-  # https://github.com/shadowsocks/v2ray-plugin/issues/292
-  # nixpkgs-update: no auto update
+  version = "1.3.2-unstable-2025-09-05";
 
   src = fetchFromGitHub {
     owner = "shadowsocks";
     repo = "v2ray-plugin";
-    rev = "v${version}";
-    hash = "sha256-iwfjINY/NQP9poAcCHz0ETxu0Nz58AmD7i1NbF8hBCs=";
+    rev = "e9af1cdd2549d528deb20a4ab8d61c5fbe51f306";
+    hash = "sha256-VkyK+Ee+RJkBixHiduFP2ET18fDNXuOf8x3h1LN9pbY=";
   };
 
-  vendorHash = "sha256-3/1te41U4QQTMeoA1y43QMfJyiM5JhaLE0ORO8ZO7W8=";
+  vendorHash = "sha256-FSYv2jC0NU21GtqRkPHjxPcdmXbiIiOM1HsL8x44gZw=";
 
-  meta = with lib; {
+  meta = {
     description = "Yet another SIP003 plugin for shadowsocks, based on v2ray";
     homepage = "https://github.com/shadowsocks/v2ray-plugin/";
-    license = licenses.mit;
-    maintainers = [ maintainers.ahrzb ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      ahrzb
+      neverbehave
+    ];
     mainProgram = "v2ray-plugin";
   };
 }
