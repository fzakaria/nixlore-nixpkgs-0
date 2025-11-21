From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcc: Exception: Failed to compile BPF module <text>
Date: Fri, 21 Nov 2025 13:06:45 +0000
Message-ID: <463712.c3562956202@nixpkgs.nixlore.dev>
In-Reply-To: <463712@nixpkgs.nixlore.dev>
References: <463712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463712#issuecomment-3562956202
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvm I could reproduce on a 6.17.7 fedora kernel... And there's actually an open issue on bcc repo: https://github.com/iovisor/bcc/issues/5388

I guess we could patch all the probes including tcp.h (I think that's the trigger?), that's a bit heavy-handed but given this issue has had no activity in months it's probably the easiest way forward..
You can just copy the file locally with this change:
```
diff --git a/tools/tcplife.py b/tools/tcplife.py
index 125f0feae87f..a47b6b5eb798 100755
--- a/tools/tcplife.py
+++ b/tools/tcplife.py
@@ -72,6 +72,8 @@
 
 # define BPF program
 bpf_text = """
+#define BPF_LOAD_ACQ	0x100	/* load-acquire */
+#define BPF_STORE_REL	0x110	/* store-release */
 #include <uapi/linux/ptrace.h>
 #include <linux/tcp.h>
 #include <net/sock.h>
```
I'll have a closer look this weekend for a better fix if possible :|
