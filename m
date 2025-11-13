From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Thu, 13 Nov 2025 23:58:38 +0000
Message-ID: <428369.rc2525295566@nixpkgs.nixlore.dev>
In-Reply-To: <428369.patch.2e38aa1b3e3b@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev> <428369.patch.2e38aa1b3e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#discussion_r2525295566
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
> @@ -21,25 +23,61 @@
> [...]
> +
> +    # CPM requires git to download the dependencies. We don't allow CPM to download the dependencies, and remove the git dependency
> +    ./no-git.patch
> +  ]
> +  ++ (lib.optional (
>      stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11"
> -  ) ./dont-use-the-uniformtypeidentifiers-framework.patch;
> +  ) ./dont-use-the-uniformtypeidentifiers-framework.patch);

```suggestion
  ++ lib.optionals (
stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11"
  ) [
    ./dont-use-the-uniformtypeidentifiers-framework.patch
  ];
```
