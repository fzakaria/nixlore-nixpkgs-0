From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: avoid IFD when using programs.ssh.knownHostsFiles
Date: Tue, 25 Jul 2023 14:18:38 +0000
Message-ID: <245045.rc1273621980@nixpkgs.nixlore.dev>
In-Reply-To: <245045.rc1271573238@nixpkgs.nixlore.dev>
References: <245045@nixpkgs.nixlore.dev> <245045.rc1271573238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245045#discussion_r1273621980
X-GitHub-Login: r-vdp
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

Alright, @roberth, I introduced the new option as proposed and added a deprecation warning for the old one so that we can hopefully remove it at some point.
