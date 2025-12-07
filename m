From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: incus-agent static builds with interpreter unusable on non-nix Linux VMs
Date: Sun, 07 Dec 2025 14:07:07 +0000
Message-ID: <468512.c3622140512@nixpkgs.nixlore.dev>
In-Reply-To: <468512@nixpkgs.nixlore.dev>
References: <468512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468512#issuecomment-3622140512
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And proof that the binary is running:

```
root@wired-impala:~# systemctl status incus-agent
WARNING: terminal is not fully functional
Press RETURN to continue
● incus-agent.service - Incus - agent
     Loaded: loaded (/usr/lib/systemd/system/incus-agent.service; static)
     Active: active (running) since Sun 2025-12-07 13:56:57 UTC; 8min ago
       Docs: https://linuxcontainers.org/incus/docs/main/
    Process: 376 ExecStartPre=/lib/systemd/incus-agent-setup (code=exited, status=0/SUCCESS)
   Main PID: 430 (incus-agent)
      Tasks: 13 (limit: 8797)
     Memory: 28.4M (peak: 29.7M)
        CPU: 479ms
     CGroup: /system.slice/incus-agent.service
             └─430 /run/incus_agent/incus-agent

Dec 07 13:56:56 distrobuilder-345b76d9-29f4-4ecd-aada-0c89df9f453b systemd[1]: Starting incus-agent.service - Incus - agent...
Dec 07 13:56:57 wired-impala systemd[1]: Started incus-agent.service - Incus - agent.
Dec 07 13:57:06 wired-impala su[562]: (to root) root on pts/0
Dec 07 13:57:06 wired-impala su[562]: pam_unix(su-l:session): session opened for user root(uid=0) by (uid=0)
```

This seems to be working correctly to me. Please provide a reproducer of what's broken, not the suspected cause.
