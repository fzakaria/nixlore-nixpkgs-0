From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/40] nixos/test-driver: set DISPLAY in nspawn
Date: Fri, 23 Oct 2026 05:35:04 +0000
Message-ID: <577672.patch.53e04c5f6c3f@nixpkgs.nixlore.dev>
In-Reply-To: <577672@nixpkgs.nixlore.dev>
References: <577672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577672/commits/53e04c5f6c3f2a8737263dc334e73a0af986a028
X-GitHub-Login: vcunat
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
 
