From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsers: 0.7.5 -> 1.0.4
Date: Thu, 15 Oct 2026 03:40:55 +0000
Message-ID: <572351.rc4278765075@nixpkgs.nixlore.dev>
In-Reply-To: <572351.patch.5728d3bb8517@nixpkgs.nixlore.dev>
References: <572351@nixpkgs.nixlore.dev> <572351.patch.5728d3bb8517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572351#discussion_r4278765075
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browsers/package.nix b/pkgs/by-name/br/browsers/package.nix
> @@ -1,66 +1,151 @@
> [...]
> +    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +      SKIA_BINARIES_URL = "file://${skiaBinaries}";
> +    };
> +
> +  doCheck = false;
> +
> +  postInstall =
> +    lib.optionalString stdenv.hostPlatform.isLinux ''

I don't like the optionalStringing of hostPlatforms, when its not a platform specific addition to the preexisting postInstall script.
For a `hostPlatform` switch case thingy, which i think this is supposed to be, I'd rather see a `if ... else if ... else throw "Unsupported platform ${stdenv.hostPlatform.system}"`.
But since the else case will never actually be used due to the meta.platform, I think its fine.
IDK you're the maintainer, you decide.
