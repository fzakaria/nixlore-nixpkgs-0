From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 18 Aug 2026 09:46:37 +0000
Message-ID: <552984.rc3802921392@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3802921392
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    "--workspace=backend"
> +    "--include=optional"
> +    "--include-workspace-root=false"
> +  ];
> +
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  NODE_OPTIONS = "--openssl-legacy-provider";

Does this work as expected with `__structuredArgs` enabled? I thought you needed to use `env.NODE_OPTIONS` unless there's some eval time build support looking for this attribute?
