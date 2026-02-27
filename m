From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: rework env handling in process.run_wrapper
Date: Fri, 27 Feb 2026 10:10:33 +0000
Message-ID: <493085.c3971988749@nixpkgs.nixlore.dev>
In-Reply-To: <493085@nixpkgs.nixlore.dev>
References: <493085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493085#issuecomment-3971988749
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada Using `PATH=${PATH-}` is a Bash-ism that doesn't work when the default remote shell is `fish`. I get this error when trying to deploy to a system that worked previously:
```
> nixos-rebuild switch --flake .#remote-server --target-host root@remote-server
building the system configuration...
copying 0 paths...
fish: ${ is not a valid variable in fish.
env -i PATH=${PATH-} test -f /nix/store/XXX-nixos-system-YYY-26.05.20260227.ZZZ/nixos-version

error: your NixOS configuration path seems to be missing essential files.
[...]
```

https://github.com/NixOS/nixpkgs/pull/493085/changes#diff-f1caf62ca7511aed6a92b63f4eb5c86aa35850ad8d64bebb6d7454435679bba1R278-R292

Is there a good spot to pivot immediate into `bash` after SSH-ing rather that sticking with the original shell? Or is cross-shell compatibility a requirement?
