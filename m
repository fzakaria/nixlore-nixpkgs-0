From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] tlsrpt-reporter: reduce noisy default logging
Date: Fri, 14 Nov 2025 19:51:37 +0000
Message-ID: <461679.patch.460a48538d76@nixpkgs.nixlore.dev>
In-Reply-To: <461679@nixpkgs.nixlore.dev>
References: <461679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461679/commits/460a48538d7650c4942091ecbbac466b27981b05
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the logs more actionable, by focusing on what it
tlsrpt-reporter does and not what it doesn't.
---
 pkgs/by-name/tl/tlsrpt-reporter/logging.patch | 27 +++++++++++++++++++
 pkgs/by-name/tl/tlsrpt-reporter/package.nix   |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/tl/tlsrpt-reporter/logging.patch

diff --git a/pkgs/by-name/tl/tlsrpt-reporter/logging.patch b/pkgs/by-name/tl/tlsrpt-reporter/logging.patch
new file mode 100644
index 000000000000..1e778c25d6b0
--- /dev/null
+++ b/pkgs/by-name/tl/tlsrpt-reporter/logging.patch
@@ -0,0 +1,27 @@
+From 32dd88d622379087ed97d9f2c07bc0155b5a9d29 Mon Sep 17 00:00:00 2001
+From: Martin Weinelt <hexa@darmstadt.ccc.de>
+Date: Sun, 27 Jul 2025 17:18:06 +0200
+Subject: [PATCH] Reduce loglevel for sleep cycle messages in loop
+
+Logging this information every 5 minutes on INFO is not super actionable
+and should be considered an implementation detail.
+---
+ tlsrpt_reporter/tlsrpt.py | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/tlsrpt_reporter/tlsrpt.py b/tlsrpt_reporter/tlsrpt.py
+index b724596..5377ba2 100644
+--- a/tlsrpt_reporter/tlsrpt.py
++++ b/tlsrpt_reporter/tlsrpt.py
+@@ -1437,9 +1437,9 @@ def run_loop(self):
+             dt = self.wakeuptime - tlsrpt_utc_time_now()
+             seconds_to_sleep = dt.total_seconds()
+             if seconds_to_sleep >= 0:
+-                logger.info("Sleeping for %d seconds", seconds_to_sleep)
++                logger.debug("Sleeping for %d seconds", seconds_to_sleep)
+             else:
+-                logger.info("Skipping sleeping for negative %d seconds", seconds_to_sleep)
++                logger.debug("Skipping sleeping for negative %d seconds", seconds_to_sleep)
+             for key, _ in sel.select(timeout=seconds_to_sleep):
+                 if key.fileobj == interrupt_read:
+                     signumb = interrupt_read.recv(1)
diff --git a/pkgs/by-name/tl/tlsrpt-reporter/package.nix b/pkgs/by-name/tl/tlsrpt-reporter/package.nix
index bbd2a6e94c4a..9cf37b46d7fd 100644
--- a/pkgs/by-name/tl/tlsrpt-reporter/package.nix
+++ b/pkgs/by-name/tl/tlsrpt-reporter/package.nix
@@ -32,6 +32,8 @@ python3.pkgs.buildPythonApplication rec {
       url = "https://github.com/sys4/tlsrpt-reporter/commit/32d00c13508dd7f9695b77e253e88c88dc838fbd.patch";
       hash = "sha256-RUNF86RkTu6DLv6/7eaY//fFB8kGzmZxQ70kdNpLxj8=";
     })
+    # https://github.com/sys4/tlsrpt-reporter/pull/48
+    ./logging.patch
   ];
 
   nativeBuildInputs = [
