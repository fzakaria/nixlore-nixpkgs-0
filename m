From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: fix build failure with wrapper
Date: Thu, 04 Jun 2026 14:21:05 +0000
Message-ID: <525720.rc3356671355@nixpkgs.nixlore.dev>
In-Reply-To: <525720.patch.cac08fcd4b5d@nixpkgs.nixlore.dev>
References: <525720@nixpkgs.nixlore.dev> <525720.patch.cac08fcd4b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525720#discussion_r3356671355
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
> @@ -83,6 +83,11 @@ rustPlatform.buildRustPackage rec {
>  
>      wrapProgram $out/bin/firefoxpwa-connector \
>        --prefix FFPWA_SYSDATA : "$out/share/firefoxpwa"
> +
> +    # Create empty `lib/firefoxpwa` directory so the Firefox wrapper won't fail
> +    # trying to disable the update checks. It will try to write to
> +    # `$out/firefoxpwa/lib/is-packaged-app`, which doesn't exist by default.

```suggestion
    # `$out/lib/firefoxpwa/is-packaged-app`, which doesn't exist by default.
```
