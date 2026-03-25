From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensmtpd: patch another usage of PATH_LIBEXEC
Date: Wed, 25 Mar 2026 05:02:59 +0000
Message-ID: <503259.patch.bddb3008a552@nixpkgs.nixlore.dev>
In-Reply-To: <503259@nixpkgs.nixlore.dev>
References: <503259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503259/commits/bddb3008a552114ea38bea45d9525eb11b2b234b
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensmtpd/proc_path.diff | 37 +++++++++++++++++++-----
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/opensmtpd/proc_path.diff b/pkgs/by-name/op/opensmtpd/proc_path.diff
index a60bb603aacf..b1e948b8ba4d 100644
--- a/pkgs/by-name/op/opensmtpd/proc_path.diff
+++ b/pkgs/by-name/op/opensmtpd/proc_path.diff
@@ -1,8 +1,8 @@
 diff --git a/usr.sbin/smtpd/smtpd.c b/usr.sbin/smtpd/smtpd.c
-index e049f07c..a1bd03a0 100644
+index 2365b1ee..b1b6bcec 100644
 --- a/usr.sbin/smtpd/smtpd.c
 +++ b/usr.sbin/smtpd/smtpd.c
-@@ -1157,6 +1157,7 @@ fork_proc_backend(const char *key, const char *conf, const char *procname)
+@@ -1224,6 +1224,7 @@ fork_proc_backend(const char *key, const char *conf, const char *procname,
  	char		path[PATH_MAX];
  	char		name[PATH_MAX];
  	char		*arg;
@@ -10,7 +10,7 @@ index e049f07c..a1bd03a0 100644
  
  	if (strlcpy(name, conf, sizeof(name)) >= sizeof(name)) {
  		log_warnx("warn: %s-proc: conf too long", key);
-@@ -1167,7 +1168,12 @@ fork_proc_backend(const char *key, const char *conf, const char *procname)
+@@ -1234,7 +1235,12 @@ fork_proc_backend(const char *key, const char *conf, const char *procname,
  	if (arg)
  		*arg++ = '\0';
  
@@ -24,20 +24,41 @@ index e049f07c..a1bd03a0 100644
  	    (ssize_t)sizeof(path)) {
  		log_warn("warn: %s-proc: exec path too long", key);
  		return (-1);
+@@ -1387,6 +1393,7 @@ fork_filter_process(const char *name, const char *command, const char *user, con
+ 	int		 sp[2], errfd[2];
+ 	struct passwd	*pw;
+ 	struct group	*gr;
++	char		*proc_path;
+ 	char		 exec[_POSIX_ARG_MAX];
+ 	int		 execr;
+ 
+@@ -1455,8 +1462,12 @@ fork_filter_process(const char *name, const char *command, const char *user, con
+ 	if (command[0] == '/')
+ 		execr = snprintf(exec, sizeof(exec), "exec %s", command);
+ 	else
++		proc_path = getenv("OPENSMTPD_PROC_PATH");
++		if (proc_path == NULL) {
++			proc_path = PATH_LIBEXEC;
++		}
+ 		execr = snprintf(exec, sizeof(exec), "exec %s/%s", 
+-		    PATH_LIBEXEC, command);
++		    proc_path, command);
+ 	if (execr >= (int) sizeof(exec))
+ 		fatalx("%s: exec path too long", name);
+ 
 diff --git a/usr.sbin/smtpd/table.c b/usr.sbin/smtpd/table.c
-index 9cfdfb99..24dfcca4 100644
+index e62b47af..2ee186bf 100644
 --- a/usr.sbin/smtpd/table.c
 +++ b/usr.sbin/smtpd/table.c
-@@ -201,6 +201,7 @@ table_create(const char *backend, const char *name, const char *tag,
+@@ -229,17 +229,23 @@ table_create(struct smtpd *conf, const char *backend, const char *name,
+ 	struct table		*t;
  	struct table_backend	*tb;
- 	char			 buf[LINE_MAX];
  	char			 path[LINE_MAX];
 +	const char		*proc_path;
  	size_t			 n;
  	struct stat		 sb;
  
-@@ -215,11 +216,16 @@ table_create(const char *backend, const char *name, const char *tag,
- 	if (name && table_find(name, NULL))
+ 	if (name && table_find(conf, name))
  		fatalx("table_create: table \"%s\" already defined", name);
  
 +	proc_path = getenv("OPENSMTPD_PROC_PATH");
