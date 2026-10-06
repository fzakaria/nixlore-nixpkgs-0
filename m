From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Tue, 06 Oct 2026 08:50:43 +0000
Message-ID: <548520.rc4193326043@nixpkgs.nixlore.dev>
In-Reply-To: <548520.patch.3f59d3e721f7@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev> <548520.patch.3f59d3e721f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#discussion_r4193326043
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtool/package.nix b/pkgs/by-name/xt/xtool/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +    hash = "sha256-8AIxc/kzEZrsJ98n10gH8yS7op8JOxQEcYm9G0wjR9Y=";
> +  };
> +
> +  patches = [
> +    # TODO: https://github.com/pointfreeco/combine-schedulers/issues/120
> +    # swift < 6.4 reads combine-schedulers' Package@swift-6.1.swift, which uses xctest-dynamic-overlay
> +    ./pin-xctest-dynamic-overlay.patch
> +  ];

@kabiroberai we might have to keep this until nixpkgs gets [swift 6.4](https://github.com/NixOS/nixpkgs/pull/574002), but I was able to remove all of the other patches, thanks!
