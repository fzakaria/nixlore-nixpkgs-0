From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: remove installed-test that always timeouts
Date: Mon, 15 Sep 2025 13:13:01 +0000
Message-ID: <443124.rc2348958243@nixpkgs.nixlore.dev>
In-Reply-To: <443124.rc2348884211@nixpkgs.nixlore.dev>
References: <443124@nixpkgs.nixlore.dev> <443124.rc2348884211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443124#discussion_r2348958243
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -241,9 +241,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  postUnpack = ''
> -    patchShebangs ${finalAttrs.src.name}/doc/*.py
> -    patchShebangs ${finalAttrs.src.name}/doc/input-filter-h.sh
> +  postPatch = ''
> +    patchShebangs doc/*.py
> +    patchShebangs doc/input-filter-h.sh
> +
> +    # Remove installed-test that runs forever

Would it be better to split the commit here or create a new PR?
