From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jj-fzf: 0.33.0 -> 0.34.0, fix missing runtime dependencies
Date: Fri, 21 Nov 2025 13:18:20 +0000
Message-ID: <456681.rc2549737872@nixpkgs.nixlore.dev>
In-Reply-To: <456681.patch.32c13387eba4@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev> <456681.patch.32c13387eba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681#discussion_r2549737872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
> @@ -8,49 +8,94 @@
> [...]
> -          fzf
> -          gawk
> -          gnused
> -          jujutsu
> -        ]
> -      }
> -    runHook postInstall
> +      --prefix PATH : "${lib.makeBinPath buildInputs}"

Using buildInputs like this is really discouraged. Please keep the old way.
