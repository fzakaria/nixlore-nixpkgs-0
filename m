From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] nixos/fastnetmon-advanced: fix license deletion
Date: Thu, 10 Dec 2026 17:36:10 +0000
Message-ID: <600436.patch.69249da31c4a@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/69249da31c4abeba63771781f78b3e630d8da3ec
X-GitHub-Login: bfortz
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
