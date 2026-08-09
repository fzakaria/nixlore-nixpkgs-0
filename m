From: "Blui42" <Blui42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: use `systemd-run` to provide `root-login` and `run`
Date: Sun, 09 Aug 2026 23:11:24 +0000
Message-ID: <550825.rc3745610663@nixpkgs.nixlore.dev>
In-Reply-To: <550825.patch.ee1b2373905e@nixpkgs.nixlore.dev>
References: <550825@nixpkgs.nixlore.dev> <550825.patch.ee1b2373905e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550825#discussion_r3745610663
X-GitHub-Login: Blui42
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

Not quite sure about the syntax, but can't this now just be `runInContainer(@ARGV)` to avoid the whole quote-then-have-sh-unquote-it ordeal?
