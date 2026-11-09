From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kache: fix build with system libraries
Date: Mon, 09 Nov 2026 06:40:05 +0000
Message-ID: <585273.rc4510056891@nixpkgs.nixlore.dev>
In-Reply-To: <585273.patch.a66bb71df703@nixpkgs.nixlore.dev>
References: <585273@nixpkgs.nixlore.dev> <585273.patch.a66bb71df703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585273#discussion_r4510056891
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
> @@ -22,6 +25,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    zstd
> +  ];
> +
> +  env = {
> +    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +

These are set by the cargo hook. You can remove them.

```suggestion
```
