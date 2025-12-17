From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudo-rs: 0.2.10 -> 0.2.11
Date: Wed, 17 Dec 2025 09:31:39 +0000
Message-ID: <471468.rc2626277050@nixpkgs.nixlore.dev>
In-Reply-To: <471468.rc2625140688@nixpkgs.nixlore.dev>
References: <471468@nixpkgs.nixlore.dev> <471468.rc2625140688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471468#discussion_r2626277050
X-GitHub-Login: r-vdp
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

Zoneinfo won't be found at runtime though, since they simply look in a small list of predefined locations.

I think we should just replace `/usr/share/zoneinfo` by `${pkgs.tzdata}/share/zoneinfo`. This codepath is used to verify the `TZ` env var, so without this we'll make it impossible to have that var preserved across the sudo call.
