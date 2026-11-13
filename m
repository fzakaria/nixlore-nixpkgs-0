From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] atopile: 0.12.5 -> 0.15.9
Date: Fri, 13 Nov 2026 00:12:40 +0000
Message-ID: <532805.rc4558086971@nixpkgs.nixlore.dev>
In-Reply-To: <532805.patch.e1d50d38a853@nixpkgs.nixlore.dev>
References: <532805@nixpkgs.nixlore.dev> <532805.patch.e1d50d38a853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532805#discussion_r4558086971
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile-kicad-python/default.nix b/pkgs/development/python-modules/atopile-kicad-python/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    protoletariat
> +  ];
> +
> +  dependencies = [
> +    protobuf
> +    pynng
> +  ]
> +  ++ (lib.optional (pythonOlder "3.13") typing-extensions);

```suggestion
  ++ lib.optionals (pythonOlder "3.13") [
    typing-extensions
  ];
```
Prefer using `optionals`.
