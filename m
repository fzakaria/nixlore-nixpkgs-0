From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fastnetmon-advanced: fix license deletion
Date: Tue, 24 Nov 2026 09:16:47 +0000
Message-ID: <592496.patch.101f12c3ad62@nixpkgs.nixlore.dev>
In-Reply-To: <592496@nixpkgs.nixlore.dev>
References: <592496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592496/commits/101f12c3ad629a9f8f944de928c79f15d911fdb9
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While license renewal follows the symlink and writes then new license to
/var/lib/fastnetmon/license.lic, when the license is expired, fnm will
try to delete /etc/fastnetmon/license.lic without following the symlink
which will fail with "Read-only filesystem" and crash the daemon.
Fix this by redirecting it using LD_PRELOAD.
---
 nixos/modules/services/networking/fastnetmon-advanced.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
index 5ed87d18c1d8..6cec17c99ee8 100644
--- a/nixos/modules/services/networking/fastnetmon-advanced.nix
+++ b/nixos/modules/services/networking/fastnetmon-advanced.nix
@@ -168,6 +168,10 @@ in
           RuntimeDirectory = "fastnetmon"; # for gobgpd config
           StateDirectory = "fastnetmon"; # for license file
         };
+        environment = {
+          LD_PRELOAD = "${pkgs.libredirect}/lib/libredirect.so";
+          NIX_REDIRECTS = "/etc/fastnetmon/license.lic=/var/lib/fastnetmon/license.lic";
+        };
       };
 
       security.polkit.enable = true;
