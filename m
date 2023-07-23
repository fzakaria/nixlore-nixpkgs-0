From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: avoid IFD when using programs.ssh.knownHostsFiles
Date: Sun, 23 Jul 2023 22:58:10 +0000
Message-ID: <245045.rc1271573238@nixpkgs.nixlore.dev>
In-Reply-To: <245045.patch.facbb35b371e@nixpkgs.nixlore.dev>
References: <245045@nixpkgs.nixlore.dev> <245045.patch.facbb35b371e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245045#discussion_r1271573238
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -27,7 +27,7 @@ let
>      )) + "\n";
>  
>    knownHostsFiles = [ "/etc/ssh/ssh_known_hosts" ]
> -    ++ map pkgs.copyPathToStore cfg.knownHostsFiles;
> +    ++ map (f: "${f}") cfg.knownHostsFiles;

This is a breaking change:

```
nix-repl> builtins.filterSource (p: t: true) "/etc/os-release"  
"/nix/store/y3nska2hgd2r0iqjh9yvxl1d920y90ay-os-release"

nix-repl> "${"/etc/os-release"}"                               
"/etc/os-release"

```

Arguably this breaks in the right direction, but I would still suggest to introduce a new option for the new semantics, just to be sure: `cfg.knownHostsPaths`?
(_Paths_ suggest that they can be just that, and not _file_ contents, so I think that's nice. Not very precise but still. I guess what matters is that it's different, fwiw)
