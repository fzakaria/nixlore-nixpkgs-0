From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rssguard: 4.8.6 -> 5.2.5, modernize, add Darwin support
Date: Fri, 16 Oct 2026 19:09:54 +0000
Message-ID: <574680.rc4298353947@nixpkgs.nixlore.dev>
In-Reply-To: <574680.patch.755df5e21170@nixpkgs.nixlore.dev>
References: <574680@nixpkgs.nixlore.dev> <574680.patch.755df5e21170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574680#discussion_r4298353947
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
> @@ -2,62 +2,118 @@
> [...]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/Applications/rssguard.app")
> +      (lib.cmakeFeature "CMAKE_INSTALL_NAME_DIR" "${placeholder "out"}/Applications/rssguard.app/Contents/MacOS")
> +    ];
> +
> +  env = {
> +    GOFLAGS = "-mod=vendor -trimpath";
> +    GOPROXY = "off";

I don't believe this is necessary. I tested building without it and it worked.
```suggestion
```
