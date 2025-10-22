From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 19:46:14 +0000
Message-ID: <450864.rc2453180972@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2452414830@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2452414830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2453180972
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/feature-freeze-teams.pl b/maintainers/scripts/feature-freeze-teams.pl
> @@ -14,39 +14,21 @@
> [...]
> -print {*STDERR} 'GitHub personal access token (no echo): ';
> -my $github_token = ReadLine(0);
> -ReadMode('restore');
> -print {*STDERR} "\n";
> -chomp $github_user;
> -chomp $github_token;
> +`gh auth status` or die "`gh` comes from `pkgs.github-cli`, or in one command:
> +nix-shell -p github-cli --run 'gh auth login'\n";

Yeah indeed this works, but you got me to double-check, and there was actually another minor problem with the script :sweat_smile:
