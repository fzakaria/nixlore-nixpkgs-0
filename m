From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/plasma6: fix fingerprint unlocking
Date: Fri, 28 Nov 2025 23:29:39 +0000
Message-ID: <466094.patch.d7036ba1d94c@nixpkgs.nixlore.dev>
In-Reply-To: <466094@nixpkgs.nixlore.dev>
References: <466094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466094/commits/d7036ba1d94c2e80be7f8e1b86a22868e3896fd9
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDE will launch two parallel PAM sessions, one expecting password and
one expecting fingerprint. When fprintd is enabled, `kde.fprintd` will
default to true and we're actually expecting fingerprint login from both
PAM sessions, which actually block password login until pam-fprintd
timeouts.
---
 nixos/modules/services/desktop-managers/plasma6.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 99326ad5a24e..feaa48c1f0d1 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -328,6 +328,9 @@ in
           enable = true;
           package = kdePackages.kwallet-pam;
         };
+        # "kde" must not have fingerprint authentication otherwise it can block password login.
+        # See https://github.com/NixOS/nixpkgs/issues/239770 and https://invent.kde.org/plasma/kscreenlocker/-/merge_requests/163.
+        fprintAuth = false;
       };
       kde-fingerprint = lib.mkIf config.services.fprintd.enable { fprintAuth = true; };
       kde-smartcard = lib.mkIf config.security.pam.p11.enable { p11Auth = true; };
