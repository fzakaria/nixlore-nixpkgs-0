From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamspeak6-client: 6.0.0-beta3.2 -> 6.0.0-beta3.3, fix update script
Date: Wed, 10 Dec 2025 12:38:01 +0000
Message-ID: <469432.rc2606506376@nixpkgs.nixlore.dev>
In-Reply-To: <469432.rc2606492778@nixpkgs.nixlore.dev>
References: <469432@nixpkgs.nixlore.dev> <469432.rc2606492778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469432#discussion_r2606506376
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak6-client/update.sh b/pkgs/by-name/te/teamspeak6-client/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell --pure -i bash -p bash curl cacert ripgrep nix nix-update
> +#!nix-shell --pure -i bash -p bash curl cacert ripgrep nix nix-update git

That was the main reason the update script was broken (other changes are just refactors):
> FileNotFoundError: [Errno 2] No such file or directory: 'git'

https://nixpkgs-update-logs.nix-community.org/teamspeak6-client/2025-12-09.log
