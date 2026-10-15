From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsers: 0.7.5 -> 1.0.4
Date: Thu, 15 Oct 2026 03:53:45 +0000
Message-ID: <572351.rc4278829511@nixpkgs.nixlore.dev>
In-Reply-To: <572351.patch.5728d3bb8517@nixpkgs.nixlore.dev>
References: <572351@nixpkgs.nixlore.dev> <572351.patch.5728d3bb8517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572351#discussion_r4278829511
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsers/package.nix b/pkgs/by-name/br/browsers/package.nix
> @@ -1,66 +1,151 @@
> [...]
> +    lib.optionalAttrs stdenv.hostPlatform.isLinux {
> +      GETTEXT_SYSTEM = "1";
> +    }
> +    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +      SKIA_BINARIES_URL = "file://${skiaBinaries}";
> +    };
> +
> +  doCheck = false;

why `doCheck = false`? 

The checks run fine for me on `x86_64-linux`.
