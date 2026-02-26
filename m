From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 23:05:32 +0000
Message-ID: <493934.c3969756431@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969756431
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple reproducer that does produce non-zero exit code:

So yeh this definitely is the issue

```
arian@framework:/etc/pam.d$ systemd-run --property PAMName=login -v --wait /bin/sh
Running as unit: run-p9328-i9329.service
Feb 27 00:05:53 framework systemd[1]: Started [systemd-run] /bin/sh.
Feb 27 00:05:53 framework (sh)[9339]: PAM unable to dlopen(/nix/store/cax4mci827xmsdi0sy0agd5jjlckw95y-util-linux-2.41.3-lastlog/lib/security/pam_lastlog2.so): /nix/store/cax4mci827xmsdi0sy0agd5jjlckw95y-util-linux-2.41.3-lastlog/lib/security/pam_lastlog2.so: undefined symbol: pam_syslog
Feb 27 00:05:53 framework (sh)[9339]: PAM adding faulty module: /nix/store/cax4mci827xmsdi0sy0agd5jjlckw95y-util-linux-2.41.3-lastlog/lib/security/pam_lastlog2.so
Feb 27 00:05:53 framework (sh)[9339]: pam_unix(login:session): session opened for user root(uid=0) by (uid=0)
Feb 27 00:05:53 framework (sh)[9339]: gkr-pam: couldn't unlock the login keyring.
Feb 27 00:05:53 framework (sh)[9339]: PAM PAM failed: Module is unknown
Feb 27 00:05:53 framework (sh)[9339]: run-p9328-i9329.service: Failed to set up PAM session: Operation not permitted
Feb 27 00:05:53 framework (sh)[9339]: run-p9328-i9329.service: Failed at step PAM spawning /bin/sh: Operation not permitted
Feb 27 00:05:53 framework systemd[1]: run-p9328-i9329.service: Main process exited, code=exited, status=224/PAM
Feb 27 00:05:53 framework systemd[1]: run-p9328-i9329.service: Failed with result 'exit-code'.
          Finished with result: exit-code
Main processes terminated with: code=exited, status=224/PAM
               Service runtime: 22ms
             CPU time consumed: 6ms
                   Memory peak: 2.8M (swap: 0B)
```
