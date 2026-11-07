From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 7.0.0 -> 7.1.1
Date: Sat, 07 Nov 2026 15:49:24 +0000
Message-ID: <583310.rc4502567109@nixpkgs.nixlore.dev>
In-Reply-To: <583310.patch.98a99667c52b@nixpkgs.nixlore.dev>
References: <583310@nixpkgs.nixlore.dev> <583310.patch.98a99667c52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583310#discussion_r4502567109
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
> @@ -55,11 +70,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  nativeCheckInputs = [
> +    ctestCheckHook
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  inherit disabledTests;
> +
> +  preCheck = ''

Normally it should be possible to just specify disabledTests directly as a list in the derivation without manually setting the array in preCheck. In this particular case, due to the spaces in the test names that requires setting `__structuredAttrs = true;` in the derivation, as otherwise the spaces will get eaten by the shell.
I just tested this myself, the package builds fine without the preCheck assignment when adding `__structuredAttrs = true;`.
