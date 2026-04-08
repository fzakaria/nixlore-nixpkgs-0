From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmtpd: fix missing braces in proc_path.diff for fork_filter_process
Date: Wed, 08 Apr 2026 18:46:46 +0000
Message-ID: <508031.patch.dd0017c90e11@nixpkgs.nixlore.dev>
In-Reply-To: <508031@nixpkgs.nixlore.dev>
References: <508031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508031/commits/dd0017c90e11d1977d4058d7b456ae2f4dc8aeb6
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The else branch in fork_filter_process was missing braces, causing
proc_path to be read uninitialised and passing garbage to sh -c,
crashing smtpd with a syntax error.
---
 pkgs/by-name/op/opensmtpd/proc_path.diff | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/opensmtpd/proc_path.diff b/pkgs/by-name/op/opensmtpd/proc_path.diff
index b1e948b8ba4d..52c8d9b63114 100644
--- a/pkgs/by-name/op/opensmtpd/proc_path.diff
+++ b/pkgs/by-name/op/opensmtpd/proc_path.diff
@@ -32,17 +32,22 @@ index 2365b1ee..b1b6bcec 100644
  	char		 exec[_POSIX_ARG_MAX];
  	int		 execr;
  
-@@ -1455,8 +1462,12 @@ fork_filter_process(const char *name, const char *command, const char *user, con
- 	if (command[0] == '/')
- 		execr = snprintf(exec, sizeof(exec), "exec %s", command);
- 	else
+@@ -1455,7 +1462,12 @@ fork_filter_process(const char *name, const char *command, const char *user, con
+-	if (command[0] == '/')
+-		execr = snprintf(exec, sizeof(exec), "exec %s", command);
+-	else
+-		execr = snprintf(exec, sizeof(exec), "exec %s/%s", 
+-		    PATH_LIBEXEC, command);
++	if (command[0] == '/') {
++		execr = snprintf(exec, sizeof(exec), "exec %s", command);
++	} else {
 +		proc_path = getenv("OPENSMTPD_PROC_PATH");
 +		if (proc_path == NULL) {
 +			proc_path = PATH_LIBEXEC;
 +		}
- 		execr = snprintf(exec, sizeof(exec), "exec %s/%s", 
--		    PATH_LIBEXEC, command);
++		execr = snprintf(exec, sizeof(exec), "exec %s/%s",
 +		    proc_path, command);
++	}
  	if (execr >= (int) sizeof(exec))
  		fatalx("%s: exec path too long", name);
  
