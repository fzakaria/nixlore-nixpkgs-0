From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: fix tests.localsend
Date: Sat, 16 Aug 2025 03:07:08 +0000
Message-ID: <434131.patch.59d14ed8d066@nixpkgs.nixlore.dev>
In-Reply-To: <434131@nixpkgs.nixlore.dev>
References: <434131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434131/commits/59d14ed8d066d9d6b989efed16f1ff9590bcc5f5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/localsend.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/localsend.nix b/nixos/tests/localsend.nix
index 047a3d1598c9..7e2905a5d77a 100644
--- a/nixos/tests/localsend.nix
+++ b/nixos/tests/localsend.nix
@@ -14,7 +14,7 @@
     machine.succeed("localsend_app >&2 &")
     machine.wait_for_open_port(53317)
     machine.wait_for_window("LocalSend", 10)
-    machine.succeed("netstat --listening --program --tcp | grep -P 'tcp.*53317.*localsend'")
-    machine.succeed("netstat --listening --program --udp | grep -P 'udp.*53317.*localsend'")
+    machine.succeed("ss --listening --tcp --numeric --processes | grep -P '53317.*localsend'")
+    machine.succeed("ss --listening --udp --numeric --processes | grep -P '53317.*localsend'")
   '';
 }
