From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: avoid IFD when using programs.ssh.knownHostsFiles
Date: Mon, 24 Jul 2023 09:34:24 +0000
Message-ID: <245045.rc1271998767@nixpkgs.nixlore.dev>
In-Reply-To: <245045.rc1271573238@nixpkgs.nixlore.dev>
References: <245045@nixpkgs.nixlore.dev> <245045.rc1271573238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245045#discussion_r1271998767
X-GitHub-Login: Atemu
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

I don't see why you'd ever want to copy some file in /etc/ to the Nix Store to include as part of a NixOS closure. That's just ...wrong.

I'd say leave a release note on this and point anyone relying on that behaviour to copy their known hosts to their config dir and include it from there instead.
