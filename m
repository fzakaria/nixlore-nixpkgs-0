From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Thu, 05 Nov 2026 13:22:11 +0000
Message-ID: <556271.rc4480948137@nixpkgs.nixlore.dev>
In-Reply-To: <556271.rc4112148874@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev> <556271.rc4112148874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#discussion_r4480948137
X-GitHub-Login: ak2k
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

Dropped with the note. The second flag alone works on pnpm 11.27.0 and 12.9.0.
