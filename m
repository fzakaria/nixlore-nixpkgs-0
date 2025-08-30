From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash-clipboard: init at 0.4.0; init module
Date: Sat, 30 Aug 2025 21:55:40 +0000
Message-ID: <438722.rc2312126246@nixpkgs.nixlore.dev>
In-Reply-To: <438722.patch.559fff38d00f@nixpkgs.nixlore.dev>
References: <438722@nixpkgs.nixlore.dev> <438722.patch.559fff38d00f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438722#discussion_r2312126246
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash-clipboard.nix b/nixos/modules/services/misc/stash-clipboard.nix
> @@ -0,0 +1,59 @@
> [...]
> +    filter = mkOption {
> +      type = types.str;
> +      default = "";
> +      example = "(password|secret|api[_-]?key|token)[=: ]+[^\s]+";
> +      description = ''
> +        A regex filter to pass to stash.
> +        Stash will not save any clipboard entries matching this filter.'';
> +    };

Might be safer to take a file here instead of asking people to commit possibly sensitive regrets (regexes) to their configuration.
