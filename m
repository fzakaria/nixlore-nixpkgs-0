From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slipshow: add configurable port to nixosTest
Date: Mon, 01 Dec 2025 14:53:47 +0000
Message-ID: <466844.patch.f4fe3e50807b@nixpkgs.nixlore.dev>
In-Reply-To: <466844@nixpkgs.nixlore.dev>
References: <466844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466844/commits/f4fe3e50807bb130d3e9417d91ca4584a4c32c25
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/slipshow.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/slipshow.nix b/nixos/tests/slipshow.nix
index 40e0f0be620e..abbbc6361e88 100644
--- a/nixos/tests/slipshow.nix
+++ b/nixos/tests/slipshow.nix
@@ -25,11 +25,9 @@
       start_all()
 
       # it may take around a minute to compile the file and serve it
-      machine.succeed("slipshow serve /etc/slipshow/bbslides.md &>/dev/null &")
+      machine.succeed("slipshow serve -p 6000 /etc/slipshow/bbslides.md &>/dev/null &")
 
-      # slipshow serves defaultly on :8080 and unfortunately cannot
-      # be changed currently
-      machine.wait_for_open_port(8080)
-      machine.succeed("curl -i 0.0.0.0:8080")
+      machine.wait_for_open_port(6000)
+      machine.succeed("curl -i 0.0.0.0:6000")
     '';
 }
