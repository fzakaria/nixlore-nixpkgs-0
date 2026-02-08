From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 08 Feb 2026 19:15:17 +0000
Message-ID: <478109.r3770007058@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#pullrequestreview-3770007058
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

First of all, thanks a lot for going through this! It's looking pretty nice already 🎉 

---

One more note my preferred Nix implementation (`nix (Lix, like Nix) 2.95.0pre20260207_b983c15`), I get the following error after build:

```
error (ignored): error: deleting cgroup 'nix-build@1rjzawrb09k0isn39ap1nghxmq0c8cr9-872415232' at '"/sys/fs/cgroup/lix.slice/lix-build.slice/nix-daemon@32-16388-38382_38383-1000.service/nix-build@1rjzawrb09k0isn39ap1nghxmq0c8cr9-872415232"': Device or resource busy
error: builder for '/nix/store/1rjzawrb09k0isn39ap1nghxmq0c8cr9-vm-test-run-containers.drv' failed with exit code 1
```

This strongly looks like something isn't cleaned up properly after the test?

```
● nix-daemon@33-12294-43634_43635-1000.service - Nix Daemon instance (PID 43634/UID 1000)
     Loaded: loaded (/etc/systemd/system/nix-daemon@.service; static)
    Drop-In: /nix/store/ms6sgxs7s4mw4diba6gzzzqvxp4w8q48-system-units/nix-daemon@.service.d
             └─overrides.conf
     Active: active (running) since Sun 2026-02-08 19:27:55 CET; 56s ago
 Invocation: f46549bd38ab4425a0a7d57b7502e57a
TriggeredBy: ● nix-daemon.socket
       Docs: man:nix-daemon
             https://docs.lix.systems/manual/lix/stable
   Main PID: 43643 (nix-daemon)
         IP: 312B in, 8.9K out
         IO: 0B read, 0B written
      Tasks: 17 (limit: 1048576)
     Memory: 21.4M (peak: 744.2M)
        CPU: 25.686s
     CGroup: /lix.slice/lix-build.slice/nix-daemon@33-12294-43634_43635-1000.service
             ├─nix-build@1rjzawrb09k0isn39ap1nghxmq0c8cr9-872415232
             │ └─payload
             │   └─init.scope
             │     └─43788 "[systemd]"
             └─supervisor
               └─43643 nix-daemon --for "43634            "

Feb 08 19:27:55 snens systemd[1]: Started Nix Daemon instance (PID 43634/UID 1000).
Feb 08 19:27:55 snens nix-daemon[43643]: remote pid 43634 is user ma27 (trusted)
```
