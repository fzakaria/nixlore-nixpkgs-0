From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Tue, 16 Dec 2025 12:16:09 +0000
Message-ID: <470084.rc2623036646@nixpkgs.nixlore.dev>
In-Reply-To: <470084.rc2620603458@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.rc2620603458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2623036646
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    wl-clipboard
> +    imagemagick
> +    wget
> +    python3
> +  ]
> +  ++ lib.optionals (stdenvNoCC.hostPlatform.system == "x86_64-linux") [
> +    gpu-screen-recorder
> +  ];

All except Python are required, and this is already the minimal set of core dependencies. If these are not included, many users would not know why many features are unavailable. It is not reasonable to expect all users to understand the documentation and code.
