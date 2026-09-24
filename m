From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/systemd: configure the gshadow database
Date: Thu, 24 Sep 2026 19:46:49 +0000
Message-ID: <566612.patch.73ed7fe2a42c@nixpkgs.nixlore.dev>
In-Reply-To: <566612@nixpkgs.nixlore.dev>
References: <566612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566612/commits/73ed7fe2a42c75b53349024564de3685562f725e
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When nss_systemd is enabled, list it as handling group shadow entries.
---
 nixos/modules/system/boot/systemd.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index c52779595d7b..fa5bfcbb6fb9 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -633,6 +633,11 @@ in
           (mkAfter [ "systemd" ])
         ]
       );
+      gshadow = (
+        mkMerge [
+          (mkAfter [ "systemd" ])
+        ]
+      );
     };
 
     environment.systemPackages = [ cfg.package ];
