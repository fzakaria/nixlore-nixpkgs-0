From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envfs: fix compatibility with systemd in initrd
Date: Fri, 06 Mar 2026 04:44:44 +0000
Message-ID: <494001.rc2893791625@nixpkgs.nixlore.dev>
In-Reply-To: <494001.patch.3a6f7a60acf4@nixpkgs.nixlore.dev>
References: <494001@nixpkgs.nixlore.dev> <494001.patch.3a6f7a60acf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494001#discussion_r2893791625
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/envfs.nix b/nixos/tests/envfs.nix
> @@ -9,15 +9,10 @@ let
> [...]
> -  name = "envfs";
> -  nodes.machine.services.envfs.enable = true;
>  
> -  testScript = ''
> -    start_all()
> -    machine.wait_until_succeeds("mountpoint -q /usr/bin/")
> -    machine.succeed(
> +  commonTests = machine: ''

This probably shouldn't be organized like this. Check https://github.com/NixOS/nixpkgs/blob/e38213b91d3786389a446dfce4ff5a8aaf6012f2/nixos/tests/all-tests.nix#L261-L268 for an example of how to make test variants.
