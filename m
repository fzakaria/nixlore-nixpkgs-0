From: "MaximilianCF" <MaximilianCF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rovium: init at 0.4.0
Date: Tue, 11 Nov 2025 20:10:24 +0000
Message-ID: <459872.rc2515605078@nixpkgs.nixlore.dev>
In-Reply-To: <459872.rc2515593954@nixpkgs.nixlore.dev>
References: <459872@nixpkgs.nixlore.dev> <459872.rc2515593954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872#discussion_r2515605078
X-GitHub-Login: MaximilianCF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rovium/package.nix b/pkgs/by-name/ro/rovium/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    autoPatchelfHook
> +    makeBinaryWrapper
> +    wrapGAppsHook3
> +    dpkg
> +  ];
> +
> +  buildInputs = [
> +    musl

Good catch — you're right, since the binary is statically linked against musl (ldd returns nothing), the runtime musl library is not needed. My mistake.
