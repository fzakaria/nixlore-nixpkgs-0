From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-hyprland: init at 1.3
Date: Fri, 01 May 2026 08:56:09 +0000
Message-ID: <515253.rc3172665139@nixpkgs.nixlore.dev>
In-Reply-To: <515253.patch.e5c239dbabb0@nixpkgs.nixlore.dev>
References: <515253@nixpkgs.nixlore.dev> <515253.patch.e5c239dbabb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515253#discussion_r3172665139
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-hyprland/package.nix b/pkgs/by-name/ca/catppuccin-hyprland/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    inherit pname version;
> +    strictDeps = true;
> +    __structuredAttrs = true;
> +
> +    src = fetchFromGitHub {
> +      owner = "catppuccin";
> +      repo = "hyprland";
> +      rev = version;

if you tried to build what you submit, you'd see it's a wrong tag: the upstream prepends `v` to the number
```suggestion
      tag = "v${finalAttrs.version}";
```
(also `tag` was specifically created for tag-based fetches, to differentiate them from commit-based ones)
