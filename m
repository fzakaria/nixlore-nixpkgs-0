From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.s3torchconnectorclient: init at 1.5.0
Date: Thu, 17 Sep 2026 09:07:12 +0000
Message-ID: <544094.rc4035033009@nixpkgs.nixlore.dev>
In-Reply-To: <544094.patch.2494bec9e516@nixpkgs.nixlore.dev>
References: <544094@nixpkgs.nixlore.dev> <544094.patch.2494bec9e516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544094#discussion_r4035033009
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/s3torchconnectorclient/default.nix b/pkgs/development/python-modules/s3torchconnectorclient/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    setuptools-rust
> +  ];
> +
> +  # Patch metrics-0.24.1 to fix E0521 borrow-checker error under newer rustc.
> +  # Backport of the fix from metrics 0.24.2. See: https://github.com/rust-lang/rust/issues/141402
> +  postPatch = ''
> +    patch -d $cargoDepsCopy/*/metrics-0.24.1 -p1 < ${./fix-metrics-0.24.1-E0521.patch}
> +  '';

Is it possible to reformat the patch so that it applies with just `patches = [ <...> ]`?
