From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Thu, 01 Jan 2026 14:35:07 +0000
Message-ID: <468166.c3703780612@nixpkgs.nixlore.dev>
In-Reply-To: <468166@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#issuecomment-3703780612
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems `--setenv PATH` doesn't work at least on 258.2

```
[arian@framework:~/Projects/nixos-stuff]$ echo $PATH
/run/wrappers/bin:/home/arian/.nix-profile/bin:/nix/profile/bin:/home/arian/.local/state/nix/profile/bin:/etc/profiles/per-user/arian/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin

[arian@framework:~/Projects/nixos-stuff]$ sudo --setenv PATH

[root@framework:/home/arian/Projects/nixos-stuff]# echo $PATH
/run/wrappers/bin:/root/.nix-profile/bin:/nix/profile/bin:/root/.local/state/nix/profile/bin:/etc/profiles/per-user/root/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin

```

any other env var works. but `PATH` seems to be ignored.
