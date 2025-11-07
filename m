From: "ttimasdf" <ttimasdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice-cn: WPS Spreadsheet (et) / Presentation (wpp) / PDF (wpspdf) cannot launch
Date: Fri, 07 Nov 2025 11:27:12 +0000
Message-ID: <459415.c3502003559@nixpkgs.nixlore.dev>
In-Reply-To: <459415@nixpkgs.nixlore.dev>
References: <459415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459415#issuecomment-3502003559
X-GitHub-Login: ttimasdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

launching with wrappers from /bin yields the same result.

However, the `wps` binary works fine. here's a trace log of `strace -f -o /tmp/wps.strace.log ./bin/wps`
```c
83174 chdir("/")                        = 0
83174 exit_group(1)                     = ?
83175 close(44)                         = 0
83175 execve("/nix/store/56lvln58kdiifrfhn4wxrgkz3b0g3l5f-wpsoffice-cn-12.1.2.22571/opt/kingsoft/wps-office/office6/wps", ["/nix/store/56lvln58kdiifrfhn4wxr"..., "/wps", "/from_prome", "/prome-pipe-token=kprometheus.83"..., "/prome-prestart-type=0"], 0x55ff122e4700 /* 103 vars */ <unfinished ...>
83174 +++ exited with 1 +++
83107 <... read resumed>, 0x7ffeb20fb5a8, 1) = ? ERESTARTSYS (To be restarted if SA_RESTART is set)
83107 --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=83174, si_uid=1000, si_status=1, si_utime=0, si_stime=0} ---
83107 read(20, "", 1)                   = 0
83175 <... execve resumed>)             = 0
83107 close(20 <unfinished ...>
83175 brk(NULL)                         = 0x55c48e3c9000
83107 <... close resumed>)              = 0
```
