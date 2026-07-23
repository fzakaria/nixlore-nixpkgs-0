From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moonshine: init at 0.13.5
Date: Thu, 23 Jul 2026 20:56:45 +0000
Message-ID: <544596.rc3641342200@nixpkgs.nixlore.dev>
In-Reply-To: <544596.rc3638675369@nixpkgs.nixlore.dev>
References: <544596@nixpkgs.nixlore.dev> <544596.rc3638675369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544596#discussion_r3641342200
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  versionCheckHook,
> +  vulkan-loader,
> +  wayland,
> +}:
> +
> +let
> +  # Fetch the C++ sources of inputtino explicitly since the inputtino-sys crate requires them to be present.
> +  # Revision matches Cargo.lock

I'm not very familiar with update scripts, but it seems like this would involve quite a bit of logic. Unless it can be done in like 3 lines of nix code, we might be over-automating here? FWIW `inputtino` isn't very active (6 pull requests merged in the last 12 months) and only gets updated ~2 per year in moonshine. There's a check below that will trigger and yell if it doesn't match.

I've added a trivial `updateScript` to deal with other updates though, which has already proven useful since upstream released 0.13.5 today.
