From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] nixos/test-driver: set DISPLAY in nspawn
Date: Fri, 17 Jul 2026 22:48:43 +0000
Message-ID: <543078.patch.53e04c5f6c3f@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/53e04c5f6c3f2a8737263dc334e73a0af986a028
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The QEMU backdoor provides DISPLAY=:0.0, but commands run through nspawn
have no DISPLAY. X11 clients consequently fail with "unable to open
display" even after the X server is running.

Set DISPLAY for nspawn commands as well.

Assisted-by: Codex gpt-5.6-sol xhigh
---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index f33cbda18f1e..7c53a45e6d0c 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1785,7 +1785,7 @@ class NspawnMachine(BaseMachine):
         # will continue to use the original /etc/profile.
         command = (
             "set -eo pipefail; "
-            "export USER=root HOME=/root; "
+            "export USER=root HOME=/root DISPLAY=:0.0; "
             f"source /etc/profile; set -u; {command}"
         )
 
