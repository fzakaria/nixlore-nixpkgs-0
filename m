From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/avahi: fix on 32 bit host platforms
Date: Tue, 18 Aug 2026 09:47:42 +0000
Message-ID: <553854.patch.7eb0bf42327c@nixpkgs.nixlore.dev>
In-Reply-To: <553854@nixpkgs.nixlore.dev>
References: <553854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553854/commits/7eb0bf42327c6fb6b3664fd733ccca1d85a3f988
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 nixos/modules/services/networking/avahi-daemon.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index 2e61b39835a2..6d22b752b2e5 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -436,6 +436,15 @@ in
           "@system-service"
           "~@privileged"
           "@chown setgroups setresuid"
+        ]
+        ++ lib.optionals pkgs.stdenv.hostPlatform.is32bit [
+          # glibc's setresuid()/setgroups() invoke the kernel's 32-bit compat
+          # syscalls (setresuid32/setgroups32) on 32-bit architectures --
+          # distinct syscalls from the ones already allowlisted above, so
+          # without these 2, avahi-daemon is killed with SIGSYS as soon as it
+          # tries to drop privileges.
+          "setgroups32"
+          "setresuid32"
         ];
         UMask = "0077";
       };
