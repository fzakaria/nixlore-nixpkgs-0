From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 18 Aug 2026 09:33:26 +0000
Message-ID: <552984.rc3802828774@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3802828774
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    "--include-workspace-root=false"
> +  ];
> +
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  NODE_OPTIONS = "--openssl-legacy-provider";
> +
> +  makeWrapperArgs = [

Upstream seems to encourage or recommend running this with jemalloc instead of the default malloc. Should we bake it in here by default maybe?

https://github.com/lklynet/aurral/blob/c70a0b6e93d6d776ad1c3b3bb2d7896d179854b3/Dockerfile#L60
