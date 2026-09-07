From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Mon, 07 Sep 2026 16:44:03 +0000
Message-ID: <559907.rc3951487533@nixpkgs.nixlore.dev>
In-Reply-To: <559907.patch.354437665531@nixpkgs.nixlore.dev>
References: <559907@nixpkgs.nixlore.dev> <559907.patch.354437665531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559907#discussion_r3951487533
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skggm/default.nix b/pkgs/development/python-modules/skggm/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +    hash = "sha256-+9XxvmcWo4GMv4n+/NV/3J+pQbMkktEoy5U1c19DsEg=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace-fail "description-file = README.md" "description_file = README.md"
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isAarch64 ''

```suggestion
  # ...
  + lib.optionalString stdenv.hostPlatform.isAarch64 ''
```
Add a comment for context please.
