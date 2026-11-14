From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use generic builder for toolchain
Date: Sat, 14 Nov 2026 23:26:30 +0000
Message-ID: <588386.rc4576172921@nixpkgs.nixlore.dev>
In-Reply-To: <588386.patch.09ad708dd31d@nixpkgs.nixlore.dev>
References: <588386@nixpkgs.nixlore.dev> <588386.patch.09ad708dd31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588386#discussion_r4576172921
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
> @@ -0,0 +1,203 @@
> [...]
> +    (replaceVars ./tzdata-1.19.patch {
> +      inherit tzdata;
> +    })
> +    ./remove-tools-1.11.patch
> +  ]
> +  ++ extraPatches
> +  # Rebuild avoidance
> +  ++ [ ./go-env-go_ldso.patch ];

rebuild avoidance is fine (and in fact, i prefer it for this; easy to verify that nothing changed if all the drvPaths are the same), but please send a cleanup to staging after this is merged :)
