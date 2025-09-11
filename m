From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.utitools: init at 0.4.0; python313Packages.osxphotos: 0.72.1 -> 0.72.3, fix build
Date: Thu, 11 Sep 2025 01:50:02 +0000
Message-ID: <441280.rc2338307504@nixpkgs.nixlore.dev>
In-Reply-To: <441280.patch.fb143d900a59@nixpkgs.nixlore.dev>
References: <441280@nixpkgs.nixlore.dev> <441280.patch.fb143d900a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441280#discussion_r2338307504
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/utitools/default.nix b/pkgs/development/python-modules/utitools/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-oI+a+sc9+qi7aFP0dLINAQekib/9pZm10A5jhVIHWvo=";
> +  };
> +
> +  build-system = [ flit-core ];
> +  dependencies =
> +    [ ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  dependencies = lib.optionals stdenv.hostPlatform.isDarwin [
```
is probably better?
