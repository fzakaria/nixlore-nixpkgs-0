From: "eljojo" <eljojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add assertion preventing DynamicUser and user at the same time
Date: Thu, 19 Feb 2026 00:13:00 +0000
Message-ID: <491875.c3923944680@nixpkgs.nixlore.dev>
In-Reply-To: <491875@nixpkgs.nixlore.dev>
References: <491875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491875#issuecomment-3923944680
X-GitHub-Login: eljojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> iirc the documented behaviour of DynamicUser is that it disables if User points to an existing user.

The problem is not so much on systemd, but the resulting interaction that happens as a result of it:

```
Service with DynamicUser=yes + User=root
   → systemd registers "root" in io.systemd.DynamicUser
   → userdb returns { homeDirectory: "/" } for "root"
   → pam_systemd (or nss-systemd in the login path) picks up this record
   → HOME=/ is set in the PAM/session environment
   → OpenSSH merges PAM environment, overwriting its own correct HOME=/root
   → user gets HOME=/
```

if I have a system configured with "the bug" mentioned in the PR description, when I ssh into the machine as root, the home of it will be set to `/`, instead of `/root`.

Systemd will be OK with it, but the entry it adds on `userdb` will cause issues.

nelly is a system without the bug, willie has the bug:

```
❯ ssh nelly.eljojo.dev -lroot
Last login: Fri Feb 13 16:24:11 2026 from 10.4.10.203

[root@nelly:~]# cd

[root@nelly:~]#
logout
Connection to nelly.eljojo.dev closed.
❯ ssh willie.eljojo.casa -lroot
Last login: Wed Feb 18 15:35:52 2026 from 10.4.10.110

[root@willie:/root]# cd

[root@willie:/]#
logout
Connection to willie.eljojo.casa closed.
```

notice how, for willie, it starts with `/root`, if I do a `cd` as root, it'll take me to `/` instead.
