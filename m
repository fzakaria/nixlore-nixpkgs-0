From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/plasma6: fix smartcard unlocking
Date: Fri, 28 Nov 2025 23:29:40 +0000
Message-ID: <466094.patch.4578ec70df62@nixpkgs.nixlore.dev>
In-Reply-To: <466094@nixpkgs.nixlore.dev>
References: <466094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466094/commits/4578ec70df628a83b4e5e704620b4d855a0c998b
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to fprint changes, ensure that kde-smartcard is dedicated to
smartcard and other two PAM configs don't use smartcard.
---
 nixos/modules/services/desktop-managers/plasma6.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index feaa48c1f0d1..9f13a2eb7c76 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -331,9 +331,16 @@ in
         # "kde" must not have fingerprint authentication otherwise it can block password login.
         # See https://github.com/NixOS/nixpkgs/issues/239770 and https://invent.kde.org/plasma/kscreenlocker/-/merge_requests/163.
         fprintAuth = false;
+        p11Auth = false;
+      };
+      kde-fingerprint = lib.mkIf config.services.fprintd.enable {
+        fprintAuth = true;
+        p11Auth = false;
+      };
+      kde-smartcard = lib.mkIf config.security.pam.p11.enable {
+        p11Auth = true;
+        fprintAuth = false;
       };
-      kde-fingerprint = lib.mkIf config.services.fprintd.enable { fprintAuth = true; };
-      kde-smartcard = lib.mkIf config.security.pam.p11.enable { p11Auth = true; };
     };
 
     security.wrappers = {
