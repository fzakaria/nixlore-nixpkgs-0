From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 02:20:40 +0000
Message-ID: <427615.rc2229985906@nixpkgs.nixlore.dev>
In-Reply-To: <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2229985906
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +   }
> +   ```
> +*/
> +let
> +  sed-scripts = {
> +    check = ./sed-scripts/${version}-check.sed;
> +    fixes = ./sed-scripts/${version}-fixes.sed;
> +    post_webfilter = ./sed-scripts/${version}-post_webfilter.sed;

This syntax is not available in Nix 2.3, the lowest that Nixpkgs still supports. As mentioned before, there's no point in making this version-generic, and you can just name the files without the version number.
