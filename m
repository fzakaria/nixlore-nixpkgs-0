From: "twoneis" <twoneis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixie: init at 05.03.26
Date: Fri, 27 Mar 2026 12:08:54 +0000
Message-ID: <498042.rc3000634212@nixpkgs.nixlore.dev>
In-Reply-To: <498042.rc2998421765@nixpkgs.nixlore.dev>
References: <498042@nixpkgs.nixlore.dev> <498042.rc2998421765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498042#discussion_r3000634212
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixie/package.nix b/pkgs/by-name/ni/nixie/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  strictDeps = true;
> +
> +  dontSetZigDefaultFlags = true;
> +
> +  zigBuildFlags = [
> +    "--system"
> +    "${deps}"
> +    "-Doptimize=${optimizeLevel}"

I'm not entirely clear on the implication here. Other big zig projects like [river] and [ghostty] use the `--system ${deps}` pattern as well, so maybe there is room for an abstraction to streamline this. Alternatively I have seen [odiff] and some others manually copying it to the global cache in the postConfigure hook, which seems more hacky to me but is perhaps preferable? 

[river]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ri/river/package.nix
[ghostty]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/gh/ghostty/package.nix
[odiff]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/od/odiff/package.nix
