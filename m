From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-ge-bin: GE-Proton11-3 -> GE-Proton11-5, add support for aarch64-linux
Date: Wed, 19 Aug 2026 12:31:34 +0000
Message-ID: <551916.rc3812946217@nixpkgs.nixlore.dev>
In-Reply-To: <551916.patch.6c6a3788df46@nixpkgs.nixlore.dev>
References: <551916@nixpkgs.nixlore.dev> <551916.patch.6c6a3788df46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551916#discussion_r3812946217
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
> @@ -9,26 +10,34 @@
>  proton-ge-bin.overrideAttrs (
>    finalAttrs: _: {
>      inherit steamDisplayName;
> +    inherit (finalAttrs.passthru.variants.${stdenvNoCC.hostPlatform.system}) src toolName;

Is this needed? proton-ge-bin also inherits from `finalAttrs`
