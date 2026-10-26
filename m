From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bum: init at 2.3
Date: Mon, 26 Oct 2026 03:57:03 +0000
Message-ID: <504310.rc4373805958@nixpkgs.nixlore.dev>
In-Reply-To: <504310.rc3641346770@nixpkgs.nixlore.dev>
References: <504310@nixpkgs.nixlore.dev> <504310.rc3641346770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504310#discussion_r4373805958
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bum/package.nix b/pkgs/by-name/bu/bum/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  autoreconfHook,
> +  fetchFromGitea,
> +  gitMinimal,

I dropped `git-extras` again.  `git root` is already an alias in `bum-core.conf`, and since git runs external commands before aliases, git-extras' `git-wip`, `git-cp` and `git-undo` shadowed bum's own commands.
