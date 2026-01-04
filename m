From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stripe-sync-engine: init at 0.48.1
Date: Sun, 04 Jan 2026 17:16:33 +0000
Message-ID: <476397.rc2659805550@nixpkgs.nixlore.dev>
In-Reply-To: <476397.patch.c44b8ccc5f9c@nixpkgs.nixlore.dev>
References: <476397@nixpkgs.nixlore.dev> <476397.patch.c44b8ccc5f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476397#discussion_r2659805550
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stripe-sync-engine/package.nix b/pkgs/by-name/st/stripe-sync-engine/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  # Patched source that allows the nixpkgs pnpm version and removes .npmrc
> +  # which expects an $NPM_TOKEN
> +  patchedSrc = runCommand "stripe-sync-engine-src-patched" { } ''
> +    cp -r ${src} $out
> +    chmod -R +w $out
> +    # Update packageManager to match nixpkgs pnpm version
> +    ${gnused}/bin/sed -i \

```suggestion
    ${lib.getExe gnused} -i \
```
