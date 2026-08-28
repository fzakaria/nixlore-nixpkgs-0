From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf: fix eval on unsupported systems
Date: Fri, 28 Aug 2026 15:40:23 +0000
Message-ID: <557301.rc3881918551@nixpkgs.nixlore.dev>
In-Reply-To: <557301.patch.6641c5dd170b@nixpkgs.nixlore.dev>
References: <557301@nixpkgs.nixlore.dev> <557301.patch.6641c5dd170b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557301#discussion_r3881918551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wk/wkhtmltopdf/package.nix b/pkgs/by-name/wk/wkhtmltopdf/package.nix
> @@ -128,7 +128,5 @@ stdenv.mkDerivation (
>      };
>    }
>    // lib.optionalAttrs (stdenv.hostPlatform.isDarwin) darwinAttrs
> -  //
> -    lib.optionalAttrs (stdenv.hostPlatform.isLinux)
> -      linuxAttrs.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}")
> +  // lib.optionalAttrs (stdenv.hostPlatform.isLinux) linuxAttrs.${stdenv.system} or { }

```suggestion
  // lib.optionalAttrs (stdenv.hostPlatform.isLinux) (linuxAttrs.${stdenv.system} or { })
```

not sure if they are optional here
