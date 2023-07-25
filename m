From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: avoid IFD when using programs.ssh.knownHostsFiles
Date: Tue, 25 Jul 2023 09:17:54 +0000
Message-ID: <245045.rc1273247875@nixpkgs.nixlore.dev>
In-Reply-To: <245045.rc1271573238@nixpkgs.nixlore.dev>
References: <245045@nixpkgs.nixlore.dev> <245045.rc1271573238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245045#discussion_r1273247875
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

Adding an option and deprecating the old one is foolproof, and doesn't need a release note, which cuts down on the time people should have to spend on their upgrade.
