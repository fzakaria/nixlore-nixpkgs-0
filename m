From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Wed, 09 Dec 2026 14:11:35 +0000
Message-ID: <599253.rc4857811232@nixpkgs.nixlore.dev>
In-Reply-To: <599253.patch.99e6003998b2@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.patch.99e6003998b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4857811232
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209141135.USY6M3yAV0ARrmCt72m7oDmJKGUfE7kDU5Dnf6T0XW4@z>

> diff --git a/pkgs/by-name/ke/keeper-commander/package.nix b/pkgs/by-name/ke/keeper-commander/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      cbor2
> +      pyobjc-framework-LocalAuthentication
> +    ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [

```suggestion
  nativeCheckInputs = [
```
On python packages both phases are the same.

Also, have you tried adding `pytestCheckHook`?
