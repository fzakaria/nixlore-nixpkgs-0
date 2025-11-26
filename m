From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatus-cli: init at 1.0.0
Date: Wed, 26 Nov 2025 13:51:05 +0000
Message-ID: <465193.rc2565092151@nixpkgs.nixlore.dev>
In-Reply-To: <465193.patch.f24c50f608ca@nixpkgs.nixlore.dev>
References: <465193@nixpkgs.nixlore.dev> <465193.patch.f24c50f608ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465193#discussion_r2565092151
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gatus-cli/package.nix b/pkgs/by-name/ga/gatus-cli/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-0acFtEIZCZMXDpYVW26u6DDwymKNJ1l9urNMgFlVXrU=";
> +  };
> +
> +  vendorHash = "sha256-LNcGNPupeyztuq5hpyDt/tIxMEI/yemhFhJHsh3ZzOU=";
> +
> +  subPackages = [ "." ];
> +

Do we have to set version too?

https://github.com/TwiN/gatus-cli/blob/bb63cb60c9dfbf1067fe1c25a79d5f44aee897af/Makefile#L3

Like

`ldflags = [ "-X main.version=${finalAttrs.version}" ];` (recommend to switch to `finalAttrs` pattern if so)
