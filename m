From: "n1t3y" <n1t3y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xray: add extraSettingsFiles option
Date: Fri, 27 Nov 2026 12:51:29 +0000
Message-ID: <562600.rc4719597644@nixpkgs.nixlore.dev>
In-Reply-To: <562600.patch.5fe62cc2d98a@nixpkgs.nixlore.dev>
References: <562600@nixpkgs.nixlore.dev> <562600.patch.5fe62cc2d98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562600#discussion_r4719597644
X-GitHub-Login: n1t3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -7,6 +7,76 @@
> [...]
> +          default =
> +            let
> +              extension = last (splitString "." config.path);
> +            in
> +            if elem extension validFormats then
> +              extension
> +            else
> +              throw "Couldn't auto-detect format for ${config.path}, please specify `format` explicitly.";

while `settingsFile` warns user if format wasn't detected, I don't find it reasonable adding behavior that would be deprecated in the future

https://github.com/NixOS/nixpkgs/pull/586236#discussion_r4535860098
