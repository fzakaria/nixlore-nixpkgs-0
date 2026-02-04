From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/37] nixos/systemd: Fix one lib.optional[s] confusion
Date: Wed, 04 Feb 2026 09:28:19 +0000
Message-ID: <486873.patch.d5a1be3073ce@nixpkgs.nixlore.dev>
In-Reply-To: <486873@nixpkgs.nixlore.dev>
References: <486873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486873/commits/d5a1be3073ce420e6f68ff35e15e563448e50bf0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 7a606afcdd9d..af394c17cabd 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -164,7 +164,7 @@ let
     "systemd-creds@.service"
     "systemd-creds.socket"
   ]
-  ++ lib.optional cfg.package.withTpm2Units [
+  ++ lib.optionals cfg.package.withTpm2Units [
     "systemd-pcrlock@.service"
     "systemd-pcrlock.socket"
   ]
