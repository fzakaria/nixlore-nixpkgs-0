From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/weblate: add missing runtime inputs
Date: Thu, 01 Jan 2026 16:16:54 +0000
Message-ID: <475943.patch.e3c89da88fee@nixpkgs.nixlore.dev>
In-Reply-To: <475943@nixpkgs.nixlore.dev>
References: <475943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475943/commits/e3c89da88fee350bf50d5b0fb129753bb3278d3d
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/weblate.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index 13b7bd85a7f7..ff56b1927db6 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -130,8 +130,12 @@ let
     inherit (finalPackage) GI_TYPELIB_PATH;
   };
 
+  # Packages needed at runtime
   weblatePath = with pkgs; [
     gitSVN
+    subversion
+    gettext
+    fontconfig
     borgbackup
 
     #optional
@@ -141,6 +145,7 @@ let
     mercurial
     openssh
   ];
+
 in
 {
 
