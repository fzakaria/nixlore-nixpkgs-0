From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.0.9
Date: Fri, 07 Aug 2026 00:51:00 +0000
Message-ID: <537252.rc3732702945@nixpkgs.nixlore.dev>
In-Reply-To: <537252.patch.f08319e3887a@nixpkgs.nixlore.dev>
References: <537252@nixpkgs.nixlore.dev> <537252.patch.f08319e3887a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537252#discussion_r3732702945
X-GitHub-Login: greg-hellings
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

Would it be possible to generate two different outputs from the one build? So you would have a `cfait.out` (or a `cfait.tui`) and a `cfait.gui` that could be referenced instead of using an argument to the package build?
