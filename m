From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Sat, 26 Sep 2026 17:27:12 +0000
Message-ID: <556271.rc4112148874@nixpkgs.nixlore.dev>
In-Reply-To: <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.patch.0846fd2fec04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r4112148874
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -389,7 +391,34 @@ In case you are patching `package.json` or `pnpm-lock.yaml`, make sure to pass `
> [...]
> +  # ...
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    makeWrapper ${lib.getExe pnpm} $out/bin/foo \
> +      --chdir $out/share/foo \
> +      --add-flag "--config.store-dir=/tmp/pnpm-store" \
> +      --add-flag "--config.verify-deps-before-run=false" \

```suggestion
      --add-flag "--config.verify-deps-before-run=false" \
```

Just the second flag seems to work for me (with pnpm v11.25.0), can you test? Also, I couldn't find any package in nixpkgs doing this, except for one that is currently using pnpm 10.
