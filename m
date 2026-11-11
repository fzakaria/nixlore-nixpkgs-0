From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c-blosc2: skip tests with zfp override
Date: Wed, 11 Nov 2026 12:39:31 +0000
Message-ID: <586685.rc4537965445@nixpkgs.nixlore.dev>
In-Reply-To: <586685.patch.c1281cf0d5ed@nixpkgs.nixlore.dev>
References: <586685@nixpkgs.nixlore.dev> <586685.patch.c1281cf0d5ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586685#discussion_r4537965445
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
> @@ -56,6 +57,15 @@ stdenv.mkDerivation (finalAttrs: {
>    # possibly https://github.com/Blosc/c-blosc2/issues/432
>    enableParallelChecking = false;
>  
> +  # test_plugin_test_zfp_rate_getitem_cells only supports the default 64-bit bitstream word of zfp
> +  ${if zfp.passthru.bitStreamWordSize != 64 then "ctestFlags" else null} = [
> +    "-E test_plugin_test_zfp_rate_getitem_cells"

I assume this is needed for structured attrs compat
```suggestion
    "-E" "test_plugin_test_zfp_rate_getitem_cells"
```
