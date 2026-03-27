From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 27 Mar 2026 11:36:54 +0000
Message-ID: <446307.c4141982671@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4141982671
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Error: cscli hubtest list: unable to load hubtest: can't find crowdsec binary: exec: "crowdsec": executable file not found in $PATH
> 
> This seems to be a tricky one to solve because simply adding the `crowdsec` to the `systemPackages` didn't solve the problem for me.

i'm sorry i didn't notice this message 
thank you for your working!

and i add "crowdsec" into my path and working on my bash or fish shell
```
[root@server:/nix/store]# crowdsec
fish: Unknown command: crowdsec
 [root@server:/nix/store]# ls /nix/store/db98s0mx016lc36xfv5bj7rhjmdvrmmh-crowdsec-1.7.6/bin/
crowdsec  notification-dummy  notification-file  notification-sentinel  notification-splunk
cscli     notification-email  notification-http  notification-slack

set -x PATH /nix/store/db98s0mx016lc36xfv5bj7rhjmdvrmmh-crowdsec-1.7.6/bin $PATH


[root@server:/nix/store]# cscli explain                                         --log "conn19:34 [30/1984]
ocal: udp://12.12.12.12:11010, remote: udp://46.11.22.123:14947, err: wait resp error: wait handshake timeout: Ela
psed(())"                                         --type easytier
WARNING Line 0/1 is missing evt.StrTime. It is most likely a mistake as it will prevent your logs to be processed
in time-machine/forensic mode.  file=/tmp/cscli_explain2361506286/parser-dump.yaml
line: connection error. local: udp://12.12.12.12:11010, remote: udp://46.11.22.123:14947, err: wait resp error: wa
it handshake timeout: Elapsed(())
        ├ s00-raw
        |       ├ 🔴 crowdsecurity/syslog-logs
        |       └ 🟢 crowdsecurity/non-syslog (+5 ~8)
        ├ s01-parse
        |       ├ 🔴 easytier/s01-parse
        |       ├ 🔴 crowdsecurity/nginx-logs
        |       ├ 🔴 crowdsecurity/sshd-logs
        |       └ 🔴 crowdsecurity/sshd-success-logs
        └-------- parser failure 🔴

[root@server:/nix/store]# crowdsec --help
Usage of crowdsec:
  -c string
        configuration file (default "/etc/crowdsec/config.yaml")
  -cpu-profile string
        write cpu profile to file
  -debug
        set log level to 'debug'
  -dsn string
        Process a single data source in time-machine
```
