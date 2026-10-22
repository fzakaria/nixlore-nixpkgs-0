From: "ann9cht" <90591960+ann9cht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sunshine: migrate avahi publish options to settings
Date: Thu, 22 Oct 2026 10:27:53 +0000
Message-ID: <577274.patch.f5350d8e949c@nixpkgs.nixlore.dev>
In-Reply-To: <577274@nixpkgs.nixlore.dev>
References: <577274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577274/commits/f5350d8e949c2c42d34ad6555fb2bbfdc9cd4a74
X-GitHub-Login: ann9cht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sunshine.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
index 50060d314a86..3dbb30863cc0 100644
--- a/nixos/modules/services/networking/sunshine.nix
+++ b/nixos/modules/services/networking/sunshine.nix
@@ -153,9 +153,10 @@ in
 
     services.avahi = {
       enable = mkDefault true;
-      publish = {
-        enable = mkDefault true;
-        userServices = mkDefault true;
+      settings.publish = {
+        disable-publishing = mkDefault false;
+        disable-user-service-publishing = mkDefault false;
+        publish-addresses = mkDefault true;
       };
     };
 
