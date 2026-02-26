From: "davidmc971" <davidmc971@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add aarch64 lmstudio package
Date: Thu, 26 Feb 2026 07:53:39 +0000
Message-ID: <491906.rc2857477875@nixpkgs.nixlore.dev>
In-Reply-To: <491906.patch.f84179233f86@nixpkgs.nixlore.dev>
References: <491906@nixpkgs.nixlore.dev> <491906.patch.f84179233f86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491906#discussion_r2857477875
X-GitHub-Login: davidmc971
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
> @@ -36,6 +39,16 @@ if stdenv.hostPlatform.isDarwin then
>          or "https://installers.lmstudio.ai/darwin/arm64/${version_aarch64-darwin}/LM-Studio-${version_aarch64-darwin}-arm64.dmg";
>      hash = args.hash or hash_aarch64-darwin;
>    }
> +else if stdenv.hostPlatform.system == "aarch64-linux" then
> +  callPackage ./linux.nix {
> +    inherit pname meta;
> +    passthru.updateScript = ./update.sh;
> +    version = version_x86_64-linux;

I think this should also be `version_aarch64-linux`
