From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Fri, 11 Dec 2026 01:07:13 +0000
Message-ID: <582335.rc4881676192@nixpkgs.nixlore.dev>
In-Reply-To: <582335.rc4725122947@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev> <582335.rc4725122947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#discussion_r4881676192
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
> @@ -61,6 +69,22 @@ stdenv.mkDerivation (
> [...]
> +        --replace-fail 't3-chrome-headless-shell' '${browserProfileName}' \
> +        --replace-fail '/**/tools/chrome-headless-shell/*/*/chrome-headless-shell' \
> +                       '${browser.browser}/libexec/chromium/chromium'
> +
> +      substituteInPlace apps/server/src/cli/browser.ts \
> +        --replace-fail 'const browser = yield* installedBrowser(baseDirPath);' \
> +                       'const browser = Option.some("${lib.getExe browser}");'
>      '';

Done in 10a220c9d86e.
