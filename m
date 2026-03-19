From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kmein@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/82] nixos/test-driver: document rationale for creating /etc/os-release
Date: Thu, 19 Mar 2026 06:10:29 +0000
Message-ID: <501226.patch.f1d0d7adae71@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/f1d0d7adae71793f805279a65f2937e846f9c822
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/lib/test-driver/src/test_driver/driver.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 8fce372eec9c..6b01828d270c 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -173,7 +173,9 @@ class Driver:
                     ["mount", "-t", "cgroup2", "none", "/sys/fs/cgroup"], check=True
                 )
 
-        # ensure /etc/os-release exists
+        # systemd-nspawn requires that /etc/os-release exists
+        # It supports SYSTEMD_NSPAWN_CHECK_OS_RELEASE=0, but that
+        # would try to "fix" it by bind mounting, which is worse.
         if not os.path.isfile("/etc/os-release"):
             subprocess.run(["touch", "/etc/os-release"], check=True)
 
