From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/boot.tmp: also clean /var/tmp on boot when cleanOnBoot is set
Date: Sun, 24 May 2026 11:42:39 +0000
Message-ID: <523600.patch.2639d77f7b4f@nixpkgs.nixlore.dev>
In-Reply-To: <523600@nixpkgs.nixlore.dev>
References: <523600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523600/commits/2639d77f7b4f27451a07706319b26931478c6985
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously only /tmp got a `D!` rule overriding systemd's upstream
tmp.conf on boot, while /var/tmp kept systemd's default `q` rule
(age-based cleanup every 30d). Add a matching `D!` rule for /var/tmp so
it is also cleared on boot, consistent with the cleanOnBoot promise.

Assisted-by: claude-code with claude-opus-4-8[1m]
---
 nixos/modules/system/boot/tmp.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index c8286979ff41..73c7cfd7ce84 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -82,6 +82,9 @@ in
       }
     ];
 
-    systemd.tmpfiles.rules = lib.optional cfg.cleanOnBoot "D! /tmp 1777 root root";
+    systemd.tmpfiles.rules = lib.optionals cfg.cleanOnBoot [
+      "D! /tmp 1777 root root"
+      "D! /var/tmp 1777 root root"
+    ];
   };
 }
