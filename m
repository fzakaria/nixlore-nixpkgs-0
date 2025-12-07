From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/plasma6: fix fingerprint unlocking
Date: Sun, 07 Dec 2025 18:45:04 +0000
Message-ID: <468752.patch.04c2eb75c64a@nixpkgs.nixlore.dev>
In-Reply-To: <468752@nixpkgs.nixlore.dev>
References: <468752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468752/commits/04c2eb75c64a4e3153de221c11b7561e6d3bf92d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDE will launch two parallel PAM sessions, one expecting password and
one expecting fingerprint. When fprintd is enabled, `kde.fprintd` will
default to true and we're actually expecting fingerprint login from both
PAM sessions, which actually block password login until pam-fprintd
timeouts.

(cherry picked from commit d7036ba1d94c2e80be7f8e1b86a22868e3896fd9)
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
