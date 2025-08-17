From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape-extensions.inkstitch: 3.1.0 -> 3.2.2
Date: Sun, 17 Aug 2025 18:43:21 +0000
Message-ID: <432955.rc2280980900@nixpkgs.nixlore.dev>
In-Reply-To: <432955.rc2269763335@nixpkgs.nixlore.dev>
References: <432955@nixpkgs.nixlore.dev> <432955.rc2269763335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432955#discussion_r2280980900
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
> @@ -5,22 +5,45 @@
> [...]
>    dependencies =
>      with python3.pkgs;
>      [
>        pyembroidery
> -      inkex
> +      # inkex upstream release & nixpkgs is too old
> +      # use nixpkgs inkex once up to date
> +      inkex-updated

afaik there is no prerelease of inkex.

inkex is released alongside inkscape. The source code is bundled within the inkscape tarball.
There aren't even any releases on the gitlab page of inkex.
This already led to weird situations where nix reported one version of inkex (the version number from inkscape), but the `__version__` attribute inside of inkex showed a different number.

tbh the easiest option would be to just wait for stable inkex and ink/stitch to become compatible again, but I fear that this might take quite a while.
