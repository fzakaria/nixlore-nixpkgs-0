From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 21:26:56 +0000
Message-ID: <493934.c3969327942@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969327942
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no `machinectl shell` doesn't create a tty. that's `machinectl login`...

Okay then the next guess is 


```
Feb 26 21:05:28 vm1 (sh)[2314]: PAM unable to dlopen(/nix/store/cax4mci827xmsdi0sy0agd5jjlckw95y-util-linux-2.41.3-lastlog/lib/security/pam_lastlog2.so): /nix/store/cax4mci827xmsdi0sy0agd5jjlckw95y-util-linux-2.41.3-lastlog/lib/security/pam_lastlog2.so: undefined symbol: pam_syslog
Feb 26 21:05:28 vm1 (sh)[2314]: PAM adding faulty module: /nix/store/cax4mci827xmsdi0sy0agd5jjlckw95y-util-linux-2.41.3-lastlog/lib/security/pam_lastlog2.so
...
Feb 26 21:05:28 vm1 (sh)[2314]: PAM PAM failed: Module is unknown
Feb 26 21:05:28 vm1 (sh)[2314]: container-shell@1.service: Failed to set up PAM session: Operation not permitted
Feb 26 21:05:28 vm1 (sh)[2314]: container-shell@1.service: Failed at step PAM spawning /bin/sh: Operation not permitted
Feb 26 21:05:28 vm1 systemd[1]: container-shell@1.service: Deactivated successfully.
Feb 26 21:05:28 vm1 systemd[1]: container-shell@1.service: Consumed 30ms CPU time over 286ms wall clock time, 10.5M memory peak, 6.2M read from disk.
```

that all seems kinda sus.
