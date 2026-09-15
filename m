From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.0.9
Date: Tue, 15 Sep 2026 02:54:49 +0000
Message-ID: <537252.rc4011490855@nixpkgs.nixlore.dev>
In-Reply-To: <537252.rc3732702945@nixpkgs.nixlore.dev>
References: <537252@nixpkgs.nixlore.dev> <537252.rc3732702945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537252#discussion_r4011490855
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

It looks here like you're generating both, though, and just removing the TUI at this step so it isn't in the final build output? Is there actually a beneficial improvement to be had? If what you're hoping to save is build time it looks like this is already producing both build outputs and you're just deleting one at the final stage here. If you want to minimize the runtime dependencies then I believe you still gain that benefit by putting the GUI and the TUI applications into separate outputs. If I build `cfait.tui` then I'll only have TUI deps whereas if I build `cfait.gui` then I'll have GUI dependencies downloaded and installed, instead.
