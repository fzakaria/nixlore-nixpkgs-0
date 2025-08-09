From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.luxer_one: init at 0-unstable-2023-03-27
Date: Sat, 09 Aug 2025 23:17:09 +0000
Message-ID: <432339.rc2265046301@nixpkgs.nixlore.dev>
In-Reply-To: <432339.patch.6eb15d0d4586@nixpkgs.nixlore.dev>
References: <432339@nixpkgs.nixlore.dev> <432339.patch.6eb15d0d4586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432339#discussion_r2265046301
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix b/pkgs/servers/home-assistant/custom-components/luxer_one/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "home-assistant-luxer-one";
> +    rev = "f6a810034ab76e6a8635de755c4a1750e86b1674";
> +    hash = "sha256-WmsL0NLe2ICqNGbEQ4vg1EzcZgIGi++G9aDyKjnmJMs=";
> +  };
> +
> +  dependencies = [
> +    ruff
> +  ];

Ruff is a linter/formatter. If you've got it from [requirements.txt](https://github.com/tjhorner/home-assistant-luxer-one/blob/main/requirements.txt), those are dev dependencies.

You are looking for `requirements` in the [manifest.json](https://github.com/tjhorner/home-assistant-luxer-one/blob/main/custom_components/luxer/manifest.json#L13), which for this component is empty because it reuses the aiohttp library that home-assistant already depends on.

```suggestion
```
