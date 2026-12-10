From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fastnetmon-advanced: fix license deletion
Date: Thu, 10 Dec 2026 15:58:22 +0000
Message-ID: <600391.patch.0e23474360e0@nixpkgs.nixlore.dev>
In-Reply-To: <600391@nixpkgs.nixlore.dev>
References: <600391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600391/commits/0e23474360e0bbf5b95ebf368eaf3a241fb52387
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While license renewal follows the symlink and writes then new license to
/var/lib/fastnetmon/license.lic, when the license is expired, fnm will
try to delete /etc/fastnetmon/license.lic without following the symlink
which will fail with "Read-only filesystem" and crash the daemon.
Fix this by redirecting it using LD_PRELOAD.

(cherry picked from commit 101f12c3ad629a9f8f944de928c79f15d911fdb9)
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
