From: "erics118" <erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: init at 0.34.0
Date: Wed, 17 Jun 2026 18:06:05 +0000
Message-ID: <524195.rc3430442929@nixpkgs.nixlore.dev>
In-Reply-To: <524195.rc3430318617@nixpkgs.nixlore.dev>
References: <524195@nixpkgs.nixlore.dev> <524195.rc3430318617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524195#discussion_r3430442929
X-GitHub-Login: erics118
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +        hash = "sha256-wAfMhHlUDQlSQBxVbne0JT0JSR1Fzkp4gSjYVG4jrEM=";
> +      }
> +    else
> +      throw "Unsupported host platform ${stdenv.hostPlatform.system}";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +

No, but we can use `null` to replace the `docker-sbx`, but not the `"."`.

Using null means we use auto-detection.

Using `null` to replace `"."` results in the same issue as the original, where the unpacking creates multiple directories and auto-detection gets confused w/ the three directories.

I would suggest keeping as-is as it is clear what it does, but we could alternatively siwtch to:

```nix
if stdenv.hostPlatform.isDarwin then "." else null;
```
