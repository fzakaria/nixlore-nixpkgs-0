From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edmarketconnector: add dependencies for plugins and add way of adding custom dependencies via an override
Date: Sat, 06 Jun 2026 21:19:52 +0000
Message-ID: <506770.rc3368252753@nixpkgs.nixlore.dev>
In-Reply-To: <506770.patch.cf68ca43b933@nixpkgs.nixlore.dev>
References: <506770@nixpkgs.nixlore.dev> <506770.patch.cf68ca43b933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506770#discussion_r3368252753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edmarketconnector/package.nix b/pkgs/by-name/ed/edmarketconnector/package.nix
> @@ -35,6 +26,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      python3.pkgs.tkinter
> +      python3.pkgs.requests
> +      python3.pkgs.pillow
> +      (python3.pkgs.watchdog.overrideAttrs {
> +        disabledTests = [
> +          "test_select_fd" # Avoid `Too many open files` error. See https://github.com/gorakhargosh/watchdog/issues/1095
> +        ];
> +      })

Why do we need this override here and not put this in the package itself?
