From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluemoon: init at 2.15
Date: Sat, 23 May 2026 10:22:19 +0000
Message-ID: <522654.rc3292579304@nixpkgs.nixlore.dev>
In-Reply-To: <522654.rc3289946014@nixpkgs.nixlore.dev>
References: <522654@nixpkgs.nixlore.dev> <522654.rc3289946014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522654#discussion_r3292579304
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluemoon/package.nix b/pkgs/by-name/bl/bluemoon/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [ ncurses ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  preInstall = ''
> +    make bluemoon.6
> +  '';
> +

I looked into using versionCheckHook, but bluemoon does not provide a --version flag and initializes ncurses immediately, which causes the check to fail in the install check.
