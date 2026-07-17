From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] nixos/test-driver: export nspawn shell environment
Date: Fri, 17 Jul 2026 22:48:42 +0000
Message-ID: <543078.patch.2921316c3072@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/2921316c30726ff2c1cee517e4db854ad14a2de0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The USER and HOME assignments currently only apply to the `source'
command. They are consequently absent from the commands run after the
profile has been loaded.

Export them so the complete nspawn command runs with the intended shell
environment.

Assisted-by: Codex gpt-5.6-sol xhigh
---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index dd46ca69b563..f33cbda18f1e 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1783,7 +1783,11 @@ class NspawnMachine(BaseMachine):
         # NOTE If the test calls switch-to-configuration (with a differently configured specialization)
         # this will use the /etc/profile of the new specialisation while `QemuMachine` nodes
         # will continue to use the original /etc/profile.
-        command = f"set -eo pipefail; USER=root HOME=/root source /etc/profile; set -u; {command}"
+        command = (
+            "set -eo pipefail; "
+            "export USER=root HOME=/root; "
+            f"source /etc/profile; set -u; {command}"
+        )
 
         cp = subprocess.run(
             [
