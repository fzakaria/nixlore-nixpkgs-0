From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/apparmor: causes `audit-rules-nixos.service` to fail
Date: Mon, 09 Feb 2026 20:51:57 +0000
Message-ID: <483085.c3873787614@nixpkgs.nixlore.dev>
In-Reply-To: <483085@nixpkgs.nixlore.dev>
References: <483085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483085#issuecomment-3873787614
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got me digging on this problem again. The AI thinks it's being smart by splitting the rules file into subcommands, but that's not what's preventing the problem. The reason that it prevents the problem is that it conveniently omitted the problematic commands (`-b 1024`, `-f 1` and `-r 0`). These commands are failing also when run manually (`sudo auditctl -b 1024` for example. They all return `There was an error while processing parameters` which is also visible in the nixos update log).

I disabled `apparmor` **and rebooted**.

It's looking pretty good now:

```
 sudo systemctl status audit-rules-nixos.service
● audit-rules-nixos.service - Load Audit Rules
     Loaded: loaded (/etc/systemd/system/audit-rules-nixos.service; enabled; preset: ignored)
     Active: active (exited) since Mon 2026-02-09 21:19:27 CET; 6min ago
 Invocation: fe732733f6ed499d9c2f6e752f84b7bd
    Process: 1374 ExecStart=/nix/store/1nkgbhzkk79vx98q3dcnhblapbqzpz6y-audit-4.1.2-unstable-2025-09-06-bin/bin/auditctl -R /nix/store/1avav4d8pkcv18xqn1n1rfk9bwv3bs1s-audit.rules/audit.rules (c>
   Main PID: 1374 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
         IO: 408K read, 0B written
   Mem peak: 2.5M
        CPU: 5ms

févr. 09 21:19:27 mjolnir auditctl[1374]: backlog_wait_time_actual 0
févr. 09 21:19:27 mjolnir auditctl[1374]: enabled 1
févr. 09 21:19:27 mjolnir auditctl[1374]: failure 1
févr. 09 21:19:27 mjolnir auditctl[1374]: pid 0
févr. 09 21:19:27 mjolnir auditctl[1374]: rate_limit 0
févr. 09 21:19:27 mjolnir auditctl[1374]: backlog_limit 1024
févr. 09 21:19:27 mjolnir auditctl[1374]: lost 0
févr. 09 21:19:27 mjolnir auditctl[1374]: backlog 0
févr. 09 21:19:27 mjolnir auditctl[1374]: backlog_wait_time 60000
févr. 09 21:19:27 mjolnir auditctl[1374]: backlog_wait_time_actual 0
```

My config's commit history confirms my memory, which is that I did try to disable `apparmor` before creating this issue, so I guess I didn't reboot.

I re-enabled `apparmor` and rebooted and now it fails again:

```
 sudo systemctl status audit-rules-nixos.service
× audit-rules-nixos.service - Load Audit Rules
     Loaded: loaded (/etc/systemd/system/audit-rules-nixos.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2026-02-09 21:49:07 CET; 20s ago
 Invocation: a72679d7a3a14784a2a59ff7282271c7
    Process: 1713 ExecStart=/nix/store/1nkgbhzkk79vx98q3dcnhblapbqzpz6y-audit-4.1.2-unstable-2025-09-06-bin/bin/auditctl -R /nix/store/1avav4d8pkcv18xqn1n1rfk9bwv3bs1s-audit.rules/audit.rules (code=exited, status=1/FAILURE)
    Process: 1721 ExecStopPost=/nix/store/1nkgbhzkk79vx98q3dcnhblapbqzpz6y-audit-4.1.2-unstable-2025-09-06-bin/bin/auditctl -e 0 (code=exited, status=255/EXCEPTION)
   Main PID: 1713 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2.9M
        CPU: 9ms

févr. 09 21:49:07 mjolnir systemd[1]: Starting Load Audit Rules...
févr. 09 21:49:07 mjolnir auditctl[1713]: No rules
févr. 09 21:49:07 mjolnir auditctl[1713]: There was an error in line 2 of /nix/store/1avav4d8pkcv18xqn1n1rfk9bwv3bs1s-audit.rules/audit.rules
févr. 09 21:49:07 mjolnir systemd[1]: audit-rules-nixos.service: Main process exited, code=exited, status=1/FAILURE
févr. 09 21:49:07 mjolnir auditctl[1721]: There was an error while processing parameters
févr. 09 21:49:07 mjolnir systemd[1]: audit-rules-nixos.service: Control process exited, code=exited, status=255/EXCEPTION
févr. 09 21:49:07 mjolnir systemd[1]: audit-rules-nixos.service: Failed with result 'exit-code'.
févr. 09 21:49:07 mjolnir systemd[1]: Failed to start Load Audit Rules.
```

@Dinth @OpalBolt can you please confirm if you are also using apparmor, and if disabling it (and rebooting) solves the problem ?
