From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Wed, 06 May 2026 22:57:23 +0000
Message-ID: <511134.rc3198010882@nixpkgs.nixlore.dev>
In-Reply-To: <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev> <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#discussion_r3198010882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute/package.nix b/pkgs/by-name/lu/lute/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-GNinja"
> +  ]
> +  # required for https
> +  ++ (lib.optionals (!stdenv.hostPlatform.isDarwin) [
> +    "-DCURL_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt"
> +  ]);

```suggestion
  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
    "-DCURL_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt"
  ];
```
