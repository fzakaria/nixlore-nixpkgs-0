From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages.php-cs-fixer: 3.95.30 -> 3.95.32; fix update script
Date: Tue, 24 Nov 2026 16:50:37 +0000
Message-ID: <592636.rc4683450287@nixpkgs.nixlore.dev>
In-Reply-To: <592636.patch.b84061d8e1c9@nixpkgs.nixlore.dev>
References: <592636@nixpkgs.nixlore.dev> <592636.patch.b84061d8e1c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592636#discussion_r4683450287
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/php-cs-fixer/update.sh b/pkgs/development/php-packages/php-cs-fixer/update.sh
> @@ -23,7 +23,24 @@ trap 'rm -rf -- "${TMPDIR}"' EXIT
> [...]
> +    pkgs = import ./. { };
> +    inherit (pkgs) lib;
> +    interpreters = pkgs.callPackage ./pkgs/development/interpreters/php { };
> +    versions = lib.mapAttrsToList (_: php: php.version) (
> +      lib.filterAttrs (name: _: builtins.match "php[0-9]+" name != null) interpreters
> +    );
> +  in
> +  "${lib.versions.majorMinor (lib.head (lib.sort lib.versionOlder versions))}.0"

```suggestion
  lib.head (lib.sort lib.versionOlder versions)
```

"${majorMinor ...}.0" sets the platform to 8.3.0 even though nixpkgs ships 8.3.37. There's no need to that, right?
