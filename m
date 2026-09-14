From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 14 Sep 2026 21:04:50 +0000
Message-ID: <543078.rc4009583438@nixpkgs.nixlore.dev>
In-Reply-To: <543078.r5202888519@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.r5202888519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4009583438
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/config.py b/nixos/lib/test-driver/src/test_driver/config.py
> @@ -1,8 +1,18 @@
> [...]
> -from pydantic import BaseModel
> +from pydantic import BaseModel, Field
> +
> +
> +class X11DisplayTargetConfiguration(BaseModel):
> +    backend: Literal["x11"]
> +    display: str = ":0"
> +    xauthority: Path = Path("/root/.Xauthority")

nit: I'm not sure the default values here are a good idea. I checked, and the surrounding nix code that generates this config should always embed these values. Including defaults here just feels like a recipe for getting bit by a typo or something that causes the surround nix code to stop providing them. Perhaps comments with example value(s) would be better?
