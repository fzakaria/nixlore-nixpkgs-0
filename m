From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depmod: add override option
Date: Thu, 09 Oct 2025 09:18:14 +0000
Message-ID: <426290.rc2416112397@nixpkgs.nixlore.dev>
In-Reply-To: <426290.patch.9c649a40078c@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev> <426290.patch.9c649a40078c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290#discussion_r2416112397
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmod/depmod-config-generator.nix b/pkgs/os-specific/linux/kmod/depmod-config-generator.nix
> @@ -0,0 +1,53 @@
> [...]
> +#####
> +let
> +  getRelativeOverridePath =
> +    entry:
> +    let
> +      # check if the modulePath is inside the aggregator environment (`modules`). If not, throw an error as the depmod reference is not possible
> +      checkModuleExists =
> +        x:

What is the point of this being a function? You're just substituting one variable name, `entry`, for another, `x`. You can just remove the argument and refer to `entry`. The way it's written now made this more confusing for me to read.
