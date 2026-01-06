From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labrador: init at 0-unstable-2026-01-05
Date: Tue, 06 Jan 2026 13:29:29 +0000
Message-ID: <477199.rc2664932076@nixpkgs.nixlore.dev>
In-Reply-To: <477199.patch.7e039ff1c859@nixpkgs.nixlore.dev>
References: <477199@nixpkgs.nixlore.dev> <477199.patch.7e039ff1c859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477199#discussion_r2664932076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labrador/package.nix b/pkgs/by-name/la/labrador/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +  dfuprogArch =
> +    {
> +      "x86_64-linux" = "x86_64";
> +      "aarch64-linux" = "arm64";
> +      "i686-linux" = "i386";
> +      "armv7l-linux" = "arm";
> +    }
> +    .${stdenv.hostPlatform.system} or null;

```suggestion
    .${stdenv.hostPlatform.system} or (throw "labrador: unsupported system ${stdenv.hostPlatform.system}");
```
