From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: use `systemd-run` to provide `root-login` and `run`
Date: Sun, 09 Aug 2026 23:52:14 +0000
Message-ID: <550825.rc3745716974@nixpkgs.nixlore.dev>
In-Reply-To: <550825.rc3745610663@nixpkgs.nixlore.dev>
References: <550825@nixpkgs.nixlore.dev> <550825.rc3745610663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550825#discussion_r3745716974
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
> @@ -520,14 +517,14 @@ sub safeRemoveTree {
> [...]
>  }
>  
>  elsif ($action eq "run") {
>      shift @ARGV; shift @ARGV;
>      # Escape command.
>      my $s = join(' ', map { s/'/'\\''/g; "'$_'" } @ARGV);
> -    runInContainer("@su@", "root", "-l", "-c", "exec " . $s);
> +    runInContainer("/bin/sh", "-l", "-c", "exec " . $s);

systemd-run does not resolve paths nor set environment variables, so this part has to be done by `/bin/sh -l`
