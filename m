From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clickhouse: 25.7.5.34-stable -> 25.8.2.29-lts
Date: Fri, 05 Sep 2025 14:14:13 +0000
Message-ID: <439142.rc2325224650@nixpkgs.nixlore.dev>
In-Reply-To: <439142.patch.f0f005c8123d@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev> <439142.patch.f0f005c8123d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142#discussion_r2325224650
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -88,6 +89,13 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
> [...]
>    dontCargoSetupPostUnpack = true;
> +  patches = [
> +    # Should not be necessary after 25.9
> +    (lib.optionalString (lib.versions.majorMinor version == "25.8") (fetchpatch {
> +      url = "https://github.com/ClickHouse/ClickHouse/commit/67a42b78cdf1c793e78c1adbcc34162f67044032.patch";
> +      sha256 = "7VF+JSztqTWD+aunCS3UVNxlRdwHc2W5fNqzDyeo3Fc=";
> +    }))
> +  ];

```suggestion

  # Should not be necessary after 25.9
  patches = lib.optional (lib.versions.majorMinor version == "25.8") (fetchpatch {
    url = "https://github.com/ClickHouse/ClickHouse/commit/67a42b78cdf1c793e78c1adbcc34162f67044032.patch";
    sha256 = "7VF+JSztqTWD+aunCS3UVNxlRdwHc2W5fNqzDyeo3Fc=";
  });
```
