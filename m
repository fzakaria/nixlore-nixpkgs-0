From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwave: fix build, modernize
Date: Sun, 01 Feb 2026 20:22:00 +0000
Message-ID: <436509.rc2751901532@nixpkgs.nixlore.dev>
In-Reply-To: <436509.patch.75f722ce650d@nixpkgs.nixlore.dev>
References: <436509@nixpkgs.nixlore.dev> <436509.patch.75f722ce650d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436509#discussion_r2751901532
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airwave/package.nix b/pkgs/by-name/ai/airwave/package.nix
> @@ -18,30 +15,21 @@
> [...]
> -    rev = version;
> -    sha256 = "1ban59skw422mak3cp57lj27hgq5d3a4f6y79ysjnamf8rpz9x4s";
> -  };
> -
>    wine-wow64 = wine.override {
>      wineRelease = "stable";
>      wineBuild = "wineWow";
>    };

This is equivalent:
```suggestion
  wine-wow64 = wineWowPackages.stableFull;
```
Also works with `wineWowPackages.stable`.
