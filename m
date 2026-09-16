From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/systemd: enable startSession for run0"
Date: Wed, 16 Sep 2026 07:12:57 +0000
Message-ID: <563795.patch.b3fe620f98f5@nixpkgs.nixlore.dev>
In-Reply-To: <563795@nixpkgs.nixlore.dev>
References: <563795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563795/commits/b3fe620f98f5326370cb04f93b693bf85fa54b66
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0ac20b8d029f5c33f8a0dbc0e121a996233b38ab.
---
 nixos/modules/system/boot/systemd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 1065a8b15387..acfb213b98e0 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -893,7 +893,6 @@ in
         # Upstream config: https://github.com/systemd/systemd/blob/main/src/run/systemd-run0.in
         setLoginUid = true;
         pamMount = false;
-        startSession = true;
       };
     };
 
