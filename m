From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wpewebkit: init at 2.50.4
Date: Mon, 02 Feb 2026 15:33:27 +0000
Message-ID: <449108.rc2754942884@nixpkgs.nixlore.dev>
In-Reply-To: <449108.patch.b37091ea4b8a@nixpkgs.nixlore.dev>
References: <449108@nixpkgs.nixlore.dev> <449108.patch.b37091ea4b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449108#discussion_r2754942884
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpewebkit/package.nix b/pkgs/by-name/wp/wpewebkit/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +    ruby
> +    unifdef
> +    wayland-protocols
> +    wayland-scanner
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    cctools
> +  ];

Since this package only supports Linux (see the platforms issue), the Darwin-specific cctools dependency and the conditional check are unnecessary and should be removed. All the dependencies and build tools in this package are Linux-specific.
