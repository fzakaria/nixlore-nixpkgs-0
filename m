From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Thu, 27 Nov 2025 20:30:19 +0000
Message-ID: <445672.rc2569918240@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2569918240
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-cross.nix b/pkgs/development/haskell-modules/configuration-cross.nix
> @@ -0,0 +1,25 @@
> [...]
> +      in
> +      lib.mapAttrs (_: noExternalInterpreter) { inherit (super) iserv-proxy libiserv network; }
> +    )
> +    iserv-proxy
> +    libiserv
> +    network
> +    ;
> +}

While not strictly needed, I grabbed this change ahead of time from #451928 since it allows keeping all 'iserv-proxy-closure' overrides in one place. The trigger being the following commit adding `splitmix` to the bunch but `configuration-nix.nix` already had a `splitmix` override
