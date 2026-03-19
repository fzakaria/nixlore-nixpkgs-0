From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/82] nixos/test-driver: document implications of sourcing /etc/profile with nspawn machines
Date: Thu, 19 Mar 2026 06:10:30 +0000
Message-ID: <501226.patch.019697db058b@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/019697db058b6738eda0cb2cdcc9f5c014c914cb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 52ab43b6d79d..664b2aae3906 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1484,8 +1484,14 @@ class NspawnMachine(BaseMachine):
         nsenter = shutil.which("nsenter")
         assert nsenter is not None
 
-        # Pull in /etc/profile, and some shell sanity.
+        # Sourcing /etc/profile on every call of `_execute` ensures a correct shell
+        # environment (correct PATH, etc.). This is slower than the QEMU version.
+        #
+        # NOTE If the test calls switch-to-configuration (with a differently configured specialization)
+        # this will use the /etc/profile of the new specialisation while `QemuMachine` nodes
+        # will continue to use the original /etc/profile.
         command = f"set -eo pipefail; source /etc/profile; set -u; {command}"
+
         cp = subprocess.run(
             [
                 nsenter,
