From: "Hunter Wilkins" <hunter.wilkins2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/metube: updated tests
Date: Fri, 10 Apr 2026 22:39:45 +0000
Message-ID: <508774.patch.32b96d63d402@nixpkgs.nixlore.dev>
In-Reply-To: <508774@nixpkgs.nixlore.dev>
References: <508774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508774/commits/32b96d63d402149317c82ea2cded647eafe79f23
X-GitHub-Login: hunterwilkins2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/metube.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/metube.nix b/nixos/tests/metube.nix
index ce5079e6af59..003619c3cc0d 100644
--- a/nixos/tests/metube.nix
+++ b/nixos/tests/metube.nix
@@ -16,5 +16,9 @@
     machine.wait_for_unit("metube.service")
     machine.wait_for_open_port(8081)
     machine.succeed("curl --fail http://localhost:8081/")
+    machine.succeed("test -d /var/lib/metube")
+    machine.succeed("test $(stat -c '%a' /var/lib/metube) = 750")
+    machine.succeed("test -d /downloads")
+    machine.succeed("test $(stat -c '%a' /downloads) = 755")
   '';
 }
