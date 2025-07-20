From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: avoid manual throw
Date: Sun, 20 Jul 2025 10:30:42 +0000
Message-ID: <426878.rc2217755149@nixpkgs.nixlore.dev>
In-Reply-To: <426878.patch.4d3f28abcefa@nixpkgs.nixlore.dev>
References: <426878@nixpkgs.nixlore.dev> <426878.patch.4d3f28abcefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426878#discussion_r2217755149
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -237,13 +234,17 @@ let
> [...]
>    # and also bind-mount its `/opt` directory.
>    # This should assist Zoom in finding all its
>    # files in the places where it expects them to be.
> -  packages.x86_64-linux = buildFHSEnv {
> +  buildFHSEnv {
>      pname = "zoom"; # Will also be the program's name!
> -    version = versions.${system} or throwSystem;
> +    version = versions.${system} or "";

This is the place where a fallback is needed for aarch64-linux. The error will look like this:

```
       error: Package ‘zoom-’ in .../pkgs/by-name/zo/zoom-us/package.nix:149 is not available on the requested hostPlatform:
```

not perfect with the missing version, but the best we can do.
