From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapp-thumbnailers: init at 1.2.8
Date: Tue, 09 Sep 2025 18:44:56 +0000
Message-ID: <428135.rc2334465268@nixpkgs.nixlore.dev>
In-Reply-To: <428135.rc2334314403@nixpkgs.nixlore.dev>
References: <428135@nixpkgs.nixlore.dev> <428135.rc2334314403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428135#discussion_r2334465268
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xapp-thumbnailers/package.nix b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  xapp,
> +
> +  dcraw,
> +  gimp,
> +  libjxl,
> +  squashfsTools,
> +
> +  # Exclude "raw" for now because dcraw is vulnerable.

Thanks for taking a look at this!

> Why do we then not make a list off formats to disable?

Makes sense, updated the PR accordingly.

> Also we should probably filter them if they are available on the platform, so that aarch64 and darwin works better.

aarch64 is fully supported, darwin is not supported at all due to `xapp`. That's also why I set `meta.platforms` to `lib.platforms.linux`. Or are you saying we should do some kind of automatic filtering based on some attribute of the dependencies?

> Also I am not a huge fan of having two lists. can we combine them somehow?

Having `disabledThumbnailers` and `allThumbnailers` now at least reduces the redundancy between them to "raw". Not sure how we could reasonably combine them, though, to be honest. Let me know if you have anything specific in mind.
