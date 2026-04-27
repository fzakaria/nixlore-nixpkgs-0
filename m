From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_hpn: 10.2p1 -> 10.3p1
Date: Mon, 27 Apr 2026 04:39:02 +0000
Message-ID: <513862.c4324149111@nixpkgs.nixlore.dev>
In-Reply-To: <513862@nixpkgs.nixlore.dev>
References: <513862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513862#issuecomment-4324149111
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new patch is pretty simple:

```patch
--- sshd-auth.c.orig	2026-04-26 20:56:18.236716000 -0700
+++ sshd-auth.c	2026-04-26 20:58:14.385157000 -0700
@@ -167,6 +167,12 @@ static struct ssh_sandbox *box;
 #ifndef HAVE_PLEDGE
 static struct ssh_sandbox *box;
 #endif
+
+/*
+ * This is compiled WITHOUT blocklistd support. This is done for patch
+ * glue in ports.
+ */
+#define BLACKLIST_NOTIFY(...)
 
 /* XXX stub */
 int
@@ -812,8 +818,10 @@ do_ssh2_kex(struct ssh *ssh)
 	free(hkalgs);
 
 	if ((r = kex_exchange_identification(ssh, -1,
-	    options.version_addendum)) != 0)
+	    options.version_addendum)) != 0) {
+		BLACKLIST_NOTIFY(ssh, BLACKLIST_AUTH_FAIL, "Banner exchange");
 		sshpkt_fatal(ssh, r, "banner exchange");
+	}
 	mm_sshkey_setcompat(ssh); /* tell monitor */
 
 	if ((ssh->compat & SSH_BUG_NOREKEY))
```
