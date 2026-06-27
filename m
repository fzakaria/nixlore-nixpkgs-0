From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/52] nixos/test-driver: support state_dir for container tests
Date: Sat, 27 Jun 2026 10:40:25 +0000
Message-ID: <535985.patch.612ff7f23c5b@nixpkgs.nixlore.dev>
In-Reply-To: <535985@nixpkgs.nixlore.dev>
References: <535985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535985/commits/612ff7f23c5bfffde6f1b6200941aafde22c9974
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude <noreply@anthropic.com>
---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index db96445af912..b4eceee8c6fc 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1684,6 +1684,7 @@ class NspawnMachine(BaseMachine):
 
         self.process = subprocess.Popen(
             [self.start_command],
+            cwd=self.state_dir,
             env={
                 "RUN_NSPAWN_ROOT_DIR": str(self.state_dir),
                 "RUN_NSPAWN_SHARED_DIR": str(self.shared_dir),
