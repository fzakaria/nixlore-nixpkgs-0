From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: openssh required for machine subcommand
Date: Thu, 25 Sep 2025 21:12:32 +0000
Message-ID: <446151.c3335960786@nixpkgs.nixlore.dev>
In-Reply-To: <446151@nixpkgs.nixlore.dev>
References: <446151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446151#issuecomment-3335960786
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If testing this on linux you'll need to also set `TZDIR`:

```
$ nix shell --ignore-environment nixpkgs#podman  --command $SHELL --norc
bash-5.2$ export TZDIR=/etc/zoneinfo/
bash-5.2$ podman machine init
Error: exec: "ssh-keygen": executable file not found in $PATH
```
> Assumes no existing podman machine
