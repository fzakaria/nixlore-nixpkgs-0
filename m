From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c-blosc2: skip tests with zfp override
Date: Wed, 11 Nov 2026 12:37:44 +0000
Message-ID: <586685.rc4537948950@nixpkgs.nixlore.dev>
In-Reply-To: <586685.rc4537901635@nixpkgs.nixlore.dev>
References: <586685@nixpkgs.nixlore.dev> <586685.rc4537901635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586685#discussion_r4537948950
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
> @@ -56,6 +57,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ${if zfp.passthru.bitStreamWordSize != 64 then "ctestFlags" else null} = [
> +    "-E test_plugin_test_zfp_rate_getitem_cells"
> +  ];
> +
> +  ${if zfp.passthru.bitStreamWordSize != 64 then "nativeCheckInputs" else null} = [
> +    ctestCheckHook
> +  ];
> +

perhaps set `disabledTests`? https://github.com/NixOS/nixpkgs/blob/f4a03c008967841f2a0b3cb7c436fc6fc31671f6/pkgs/by-name/ct/ctestCheckHook/ctest-check-hook.sh#L23

EDIT: or maybe not
