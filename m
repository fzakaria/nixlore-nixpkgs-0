From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add extraFlags option to slurmctld service
Date: Tue, 23 Dec 2025 16:38:56 +0000
Message-ID: <471996.rc2643740826@nixpkgs.nixlore.dev>
In-Reply-To: <471996.patch.b740fb3106c5@nixpkgs.nixlore.dev>
References: <471996@nixpkgs.nixlore.dev> <471996.patch.b740fb3106c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471996#discussion_r2643740826
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -429,7 +452,16 @@ in
>  
>          serviceConfig = {
>            Type = "forking";
> -          ExecStart = "${wrappedSlurm}/bin/slurmctld";
> +          ExecStart =
> +            let
> +              isLong = optionName: builtins.stringLength optionName > 1;
> +              flagFormat = optionName: {

You may not need a custom option format here if `slurmctld`'s option parser behaves like a standard GNU-style parser. Please check if `toCommandLineGNU` (of course with `utils.escapeSystemdExecArgs`, as mentioned in my other comment) suffices, if not, you can keep it the way it is and simply set `sep` to `null`.

For context: For regular GNU-style option parsers, it is preferable to put the option argument right after the option itself, without any separation, e.g. like `-ffile.txt`, because it removes ambiguity. That's why `toCommandLineGNU` does it that way. The problem is that every home-grown parser has its own strange and unexpected behavior, so `toCommandLineGNU` is not applicable across the board, which is why `toCommandLine` exists.
