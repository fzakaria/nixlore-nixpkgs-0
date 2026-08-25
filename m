From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-alertmanager: fix ui build
Date: Tue, 25 Aug 2026 06:26:41 +0000
Message-ID: <556289.rc3850115448@nixpkgs.nixlore.dev>
In-Reply-To: <556289.patch.9aedad8eb453@nixpkgs.nixlore.dev>
References: <556289@nixpkgs.nixlore.dev> <556289.patch.9aedad8eb453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556289#discussion_r3850115448
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix b/pkgs/by-name/pr/prometheus-alertmanager/elm-ui.nix
> @@ -13,6 +13,7 @@ buildNpmPackage (finalAttrs: {
>    postPatch = ''
>      # don't download elm from github
>      sed -i '/"elm":/d' package.json
> +    substituteInPlace elm.json --replace-fail "0.19.1" "${elmPackages.elm.version}"

I would open PR upstream and add a comment with link to the PR.
