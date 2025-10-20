From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Mon, 20 Oct 2025 00:35:09 +0000
Message-ID: <443747.rc2443586549@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2443586549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    "--gopherroot=/share/gophernicus/gopher"
> +  ]
> +  ++ (lib.optionals systemdSupport [
> +    "--listener=systemd"
> +  ])
> +  ++ (lib.optionals stdenv.hostPlatform.isDarwin [
> +    "--listener=mac"
> +  ]);

```suggestion
  ++ lib.optionals systemdSupport [
    "--listener=systemd"
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    "--listener=mac"
  ];
```
