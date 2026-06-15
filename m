From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chunk-cli: new package
Date: Mon, 15 Jun 2026 05:50:19 +0000
Message-ID: <496937.rc3411277971@nixpkgs.nixlore.dev>
In-Reply-To: <496937.patch.1d2e0a918d51@nixpkgs.nixlore.dev>
References: <496937@nixpkgs.nixlore.dev> <496937.patch.1d2e0a918d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496937#discussion_r3411277971
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chunk-cli/package.nix b/pkgs/by-name/ch/chunk-cli/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  # Tarball has no top-level directory (single binary), so extract into one
> +  unpackCmd = "mkdir -p chunk-cli && tar xf $curSrc -C chunk-cli";
> +  sourceRoot = "chunk-cli";
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    binary=$(find . -type f -executable \( -name 'chunk' -o -name 'chunk-cli' \) 2>/dev/null | head -1)

Could we just install the known binary instead of trying to dynamically find it like this?
