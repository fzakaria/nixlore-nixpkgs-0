From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Fri, 26 Sep 2025 16:26:29 +0000
Message-ID: <444470.rc2382884683@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2376132938@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2376132938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2382884683
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/default.nix b/pkgs/os-specific/cygwin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    in
> +    {
> +      w32api = callPackage ./w32api { };
> +      w32api-headers = callPackage ./w32api/headers.nix { };
> +
> +      newlib-cygwin = callPackage ./newlib-cygwin { };
> +      # this is here to avoid symlinks being made to cygwin1.dll in /nix/store
> +      newlib-cygwin-nobin = callPackage ./newlib-cygwin/nobin.nix { };

See the very long thread in https://github.com/NixOS/nixpkgs/issues/431820

I agree while we might throw in the towel and do `$lib/bin`, we should definitely not do `$bin/bin`.
