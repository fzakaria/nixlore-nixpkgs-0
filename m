From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wivrn: fix evaluation warnings after avahi settings move
Date: Fri, 23 Oct 2026 18:07:06 +0000
Message-ID: <577970.patch.a6be64ce4bb9@nixpkgs.nixlore.dev>
In-Reply-To: <577970@nixpkgs.nixlore.dev>
References: <577970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577970/commits/a6be64ce4bb9ad800d2128881c73a9449b410834
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/wivrn.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
index a47829280346..e02af2015107 100644
--- a/nixos/modules/services/video/wivrn.nix
+++ b/nixos/modules/services/video/wivrn.nix
@@ -237,9 +237,10 @@ in
     services = {
       avahi = {
         enable = true;
-        publish = {
-          enable = true;
-          userServices = true;
+        settings.publish = {
+          disable-publishing = false;
+          disable-user-service-publishing = false;
+          publish-addresses = true;
         };
       };
     };
