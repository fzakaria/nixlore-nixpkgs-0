From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retoc: init at 0.1.5
Date: Sun, 04 Oct 2026 05:31:12 +0000
Message-ID: <513969.rc4176277916@nixpkgs.nixlore.dev>
In-Reply-To: <513969.rc3157893658@nixpkgs.nixlore.dev>
References: <513969@nixpkgs.nixlore.dev> <513969.rc3157893658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513969#discussion_r4176277916
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retoc/package.nix b/pkgs/by-name/re/retoc/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "-p"
> +    "retoc_cli"
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    install -Dm444 ${oodleLib} "$out/bin/liboo2corelinux64.so.9"

`meta.platforms` explicitly restricts the bundled Linux x86-64 library to `x86_64-linux`. The hosted [worker build](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37175833460) passed for PR revision `6e014416b461d4ca2bfc0355cb6df56a38fa7f62`; its checksummed report records `retoc` built with no failed packages.
