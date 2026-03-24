From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Tue, 24 Mar 2026 03:08:36 +0000
Message-ID: <490230.rc2978722668@nixpkgs.nixlore.dev>
In-Reply-To: <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev> <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#discussion_r2978722668
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playwright-cli/package.nix b/pkgs/by-name/pl/playwright-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-Ao3phIPinliFDK04u/V3ouuOfwMDVf/qBUpQPESziFQ=";
> +  };
> +
> +  npmDepsHash = "sha256-4x3ozVrST6LtLoHl9KtmaOKrkYwCK84fwEREaoNaESc=";
> +
> +  dontNpmBuild = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeBinaryWrapper ];
```
Use makeBinaryWrapper instead of makeWrapper. Since this wrapper only uses --set-default and doesn't need runtime shell features, makeBinaryWrapper is sufficient and preferred.

> Using the makeBinaryWrapper implementation is usually preferred, as it creates a tiny compiled wrapper executable, that can be used as a shebang interpreter. This is needed mostly on Darwin, where shebangs cannot point to scripts, [due to a limitation with the execve-syscall](https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working).
https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#makewrapper-executable-wrapperfile-args-fun-makewrapper
