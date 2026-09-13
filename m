From: "nemeott" <nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.0.9
Date: Sun, 13 Sep 2026 11:18:08 +0000
Message-ID: <537252.rc3999463025@nixpkgs.nixlore.dev>
In-Reply-To: <537252.rc3732702945@nixpkgs.nixlore.dev>
References: <537252@nixpkgs.nixlore.dev> <537252.rc3732702945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537252#discussion_r3999463025
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      # As a workaround, strip manually before running patchelf.
> +      # $STRIP -S $out/bin/cfait-gui
> +
> +      patchelf --add-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/cfait-gui
> +    ''
> +    + ''
> +      # Remove TUI binary from GUI package to keep them separate
> +      rm $out/bin/cfait

So you want me to do it like the other PR (#481455)? In that case the only difference would be how we add the extra library paths. I just thought it might be useful to only build the desired one, especially for local builds.
