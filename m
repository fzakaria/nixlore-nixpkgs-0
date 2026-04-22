From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/test-driver: actually fail if vde_switch process crashes
Date: Wed, 22 Apr 2026 06:01:21 +0000
Message-ID: <512268.patch.f27aeb05e1eb@nixpkgs.nixlore.dev>
In-Reply-To: <512268@nixpkgs.nixlore.dev>
References: <512268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512268/commits/f27aeb05e1eb7f90d68eadabefbace043733d1be
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found when running locally that if `vde_switch` crashes, we just
permanently end up in a state where its stdout appears readable, but we
find no lines to read. I think this is a quirky interaction between
nonblocking mode and the underlying implementation of `readline`.
Whatever the root cause, I believe this is the correct fix: stdout is
line buffered, so if it's readable, we should find a line. If we don't
then the process must be dead.

Also log the output at debug level while we're waiting for `vde_switch`
to start. Previously we were blackholing it, which made debugging issues
quite challenging.
---
 nixos/lib/test-driver/src/test_driver/vlan.py | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/lib/test-driver/src/test_driver/vlan.py b/nixos/lib/test-driver/src/test_driver/vlan.py
index 232749da7544..12249f0be304 100644
--- a/nixos/lib/test-driver/src/test_driver/vlan.py
+++ b/nixos/lib/test-driver/src/test_driver/vlan.py
@@ -35,6 +35,9 @@ def readline_with_timeout(
             # works if the file descriptor is in non-blocking mode!
             while line := readable.readline():
                 yield line
+            else:
+                raise Exception("no lines found. perhaps the process has died?")
+
     finally:
         fcntl.fcntl(fd, fcntl.F_SETFL, og_flags)
 
@@ -120,6 +123,7 @@ class VLan:
         for line in readline_with_timeout(
             self.process.stdout, timeout=dt.timedelta(seconds=5)
         ):
+            self.logger.debug(f"vde_switch[{self.nr}]: {line.rstrip()}")
             if "1000 Success" in line:
                 break
 
