From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 16:21:40 +0000
Message-ID: <429553.rc2243228658@nixpkgs.nixlore.dev>
In-Reply-To: <429553.rc2243167562@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.rc2243167562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2243228658
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/audit.nix b/nixos/tests/audit.nix
> @@ -0,0 +1,37 @@
> [...]
> +    machine.wait_for_unit("auditd.service")
> +
> +    with subtest("Audit subsystem gets enabled"):
> +      assert "enabled 1" in machine.succeed("auditctl -s")
> +
> +    with subtest("Custom rule produces audit traces"):
> +      machine.succeed("hello")
> +      machine.succeed("ausearch -k nixos-test")

Wait what? That's interesting...
Doing the following in a repl succeeds:
```
$ auditctl -a always,exit -F arch=b64 -S exit_group -F exe=/nix/store/hhg83gh653wjw4ny49xn92f13v2j1za4-hello-2.12.2/bin/hello -k nixos-test
$ ausearch -k nixos-test
Config file /etc/audit/auditd.conf doesn't exist, skipping
----
time->Wed Jul 30 18:19:24 2025
type=PROCTITLE msg=audit(1753892364.183:1067): proctitle=617564697463746C002D6100616C776179732C65786974002D46006172636800623634002D5300657869745F67726F7570002D4600657865002F6E69782F73746F72652F68686738336768363533776A77346E793439786E393266313376326A317A61342D68656C6C6F2D322E31322E322F62696E2F68656C6C6F002D6B006E
type=PATH msg=audit(1753892364.183:1067): item=0 name="/nix/store/hhg83gh653wjw4ny49xn92f13v2j1za4-hello-2.12.2/bin/" inode=30344220 dev=00:23 mode=040555 ouid=0 ogid=0 rdev=00:00 nametype=PARENT cap_fp=0 cap_fi=0 cap_fe=0 cap_fver=0 cap_frootid=0
type=CWD msg=audit(1753892364.183:1067): cwd="/home/grimmauld"
type=SOCKADDR msg=audit(1753892364.183:1067): saddr=100000000000000000000000
type=SYSCALL msg=audit(1753892364.183:1067): arch=c000003e syscall=44 success=yes exit=1136 a0=4 a1=7ffc356f5680 a2=470 a3=0 items=1 ppid=2631021 pid=2659086 auid=0 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=pts11 ses=9 comm="auditctl" exe="/nix/store/8ivp05vbg85vyqr2zl4c92gnw1safhiy-audit-4.1.0-bin/bin/auditctl" subj=unconfined key=(null)
type=CONFIG_CHANGE msg=audit(1753892364.183:1067): auid=0 ses=9 subj=unconfined op=add_rule key="nixos-test" list=4 res=1
```
So i guess the rule file loading doesn't log, but an explicit `auditctl` call does? Interesting, i did not know that! Oh well, i am not sure this is behavior we can solidly rely on, the `-sc` filter is probably better. Sorry for that though.
