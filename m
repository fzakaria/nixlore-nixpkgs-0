From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspi-utils: init at 0-unstable-2025-10-02
Date: Thu, 09 Oct 2025 09:49:03 +0000
Message-ID: <449925.rc2416197453@nixpkgs.nixlore.dev>
In-Reply-To: <449925.rc2414668312@nixpkgs.nixlore.dev>
References: <449925@nixpkgs.nixlore.dev> <449925.rc2414668312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449925#discussion_r2416197453
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raspi-utils/package.nix b/pkgs/by-name/ra/raspi-utils/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "raspberrypi";
> +    repo = "utils";
> +    rev = "9f61b87db715fe9729305e242de8412d8db4153c";
> +    hash = "sha256-LAEAjxb6+lQKo2VUknkuZa5sK37k6SjF+imj/7qyOe4=";
> +  };
> +

I'm doing some testing at the moment, adding @RossSmyth 's suggestions.

Would patching be preferred over `wrapProgram`? It looks like `overlaycheck` is doing some more complicated stuff so patching may be needed anyway, but `kdtc` is just calling `'dtc'`, so if it's on the `PATH` that could be enough?
