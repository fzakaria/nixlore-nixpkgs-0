From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Thu, 07 May 2026 09:06:38 +0000
Message-ID: <441878.rc3200214602@nixpkgs.nixlore.dev>
In-Reply-To: <441878.patch.63b4d66ff5d3@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.patch.63b4d66ff5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r3200214602
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -324,6 +339,34 @@ in
> [...]
> +
> +        Available themes can be found below `pkgs.home-assistant-custom-themes`.
> +
> +        ::: {.note}
> +        If this list is non-empty, the module will automatically set
> +        `frontend.themes` in {option}`services.home-assistant.config`.
> +        Setting `frontend.themes` manually when `customThemes` is non-empty
> +        is an error.

What does `is an error mean`? Result in a conflict? Not merge? I think we should be clearer here.


```suggestion
        When `customThemes` is set, the module takes authoritative control over the `frontend.themes` setting.
        
```
