From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/yubikey-manager: ensure `plugdev` group exists
Date: Thu, 11 Jun 2026 08:38:02 +0000
Message-ID: <530644.patch.8f7ac3438317@nixpkgs.nixlore.dev>
In-Reply-To: <530644@nixpkgs.nixlore.dev>
References: <530644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530644/commits/8f7ac3438317bd6b9c9f1adf23b9ed6f1bb80a37
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udev rules shipped with `yubikey-personalization` require `plugdev` group to exist.
---
 nixos/modules/programs/yubikey-manager.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/yubikey-manager.nix b/nixos/modules/programs/yubikey-manager.nix
index 3f38beabf474..5e6b86c53a8f 100644
--- a/nixos/modules/programs/yubikey-manager.nix
+++ b/nixos/modules/programs/yubikey-manager.nix
@@ -27,5 +27,7 @@ in
       # we can get them from yubikey-personalization.
       udev.packages = [ pkgs.yubikey-personalization ];
     };
+
+    users.groups.plugdev = { };
   };
 }
