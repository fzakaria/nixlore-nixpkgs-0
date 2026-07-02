From: "AnnoyingRain5" <AnnoyingRain5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3beans: init at 0-unstable-2026-06-17
Date: Thu, 02 Jul 2026 01:55:39 +0000
Message-ID: <528345.rc3509985911@nixpkgs.nixlore.dev>
In-Reply-To: <528345.rc3507466879@nixpkgs.nixlore.dev>
References: <528345@nixpkgs.nixlore.dev> <528345.rc3507466879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528345#discussion_r3509985911
X-GitHub-Login: AnnoyingRain5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "3Beans";
> +    rev = "2fc156ca6e2067ac8e66fcb17052f05b163c36d8";
> +    hash = "sha256-DwzHZ/hM+dJUzKT4DGxD50vK+a54JbYyusO2LtpJATo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    wxwidgets_3_3

wxwidgets is required at build time, but runs fine without it being in the runtime environment.

Most apps that don't follow this pattern don't have `strictDeps` enabled. Notably though, `cemu` does. Although, I was able to remove `wxwidgets_3_2` from cemu's buildInputs and it still runs fine.
