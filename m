From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentofu, terraform: refactor, use finalAttrs pattern
Date: Fri, 06 Nov 2026 09:50:00 +0000
Message-ID: <582657.rc4491124225@nixpkgs.nixlore.dev>
In-Reply-To: <582657.rc4490453624@nixpkgs.nixlore.dev>
References: <582657@nixpkgs.nixlore.dev> <582657.rc4490453624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582657#discussion_r4491124225
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
> @@ -5,197 +5,156 @@
> [...]
> -            #    exactly is being changed.
> -            #
> -            # 3. Specifying overrides on the wrapper is unsupported.
> -            #
> -            # See nixpkgs#158620 for details.
> -            overrideDerivation = f: (pluggable (opentofu.overrideDerivation f)).withPlugins plugins;
> -            overrideAttrs = f: (pluggable (opentofu.overrideAttrs f)).withPlugins plugins;
> -            override = x: (pluggable (opentofu.override x)).withPlugins plugins;

- #583948
