From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudo-rs: 0.2.10 -> 0.2.11
Date: Wed, 17 Dec 2025 13:49:02 +0000
Message-ID: <471468.rc2627146635@nixpkgs.nixlore.dev>
In-Reply-To: <471468.rc2625140688@nixpkgs.nixlore.dev>
References: <471468@nixpkgs.nixlore.dev> <471468.rc2625140688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471468#discussion_r2627146635
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
> @@ -7,29 +7,28 @@
> [...]
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
>    buildInputs = [ pam ];
>  
>    postPatch = ''
> -    substituteInPlace build.rs \
> -      --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"

I would favor keeping both /etc/zoneinfo and the full path, in that order. While people could in theory use this on other platforms, being such a core OS tool I think our primary focus should be nixos. Having both shouldn't hurt, but is more user friendly in case someone wants to specify the full path to the zoneinfo file. e.g. in this case: https://github.com/trifectatechfoundation/sudo-rs/blob/796262194aa8c75f4dabf6a4142330ba71523538/src/sudo/env/environment.rs#L323-L325 they could specify `/etc/zoneinfo/Europe/Amsterdam`.

Do people actually do this? Probably not, but that's what the code supports. :)
