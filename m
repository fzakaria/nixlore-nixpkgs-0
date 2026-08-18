From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badkeys: fix tests
Date: Tue, 18 Aug 2026 07:14:00 +0000
Message-ID: <553608.rc3801823166@nixpkgs.nixlore.dev>
In-Reply-To: <553608.rc3801476682@nixpkgs.nixlore.dev>
References: <553608@nixpkgs.nixlore.dev> <553608.rc3801476682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553608#discussion_r3801823166
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/badkeys/package.nix b/pkgs/by-name/ba/badkeys/package.nix
> @@ -18,6 +19,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      hash = "sha256-i6wKe3djZL2tHjq3UrC+edU6Gz8EYSXSUry61BaI0v4=";
>    };
>  
> +  patches = [
> +    # TODO: remove on version > 0.0.19
> +    (fetchpatch {

Looks like `fetchpatch2` has the issue which requires specifying `?full_index=1` for github patches, but `fetchpatch` works fine without it as it removes the `index 0000...aaaaa` lines.

Also looks like `full_index=1` doesn't always work for all github patch endpoints, https://github.com/NixOS/nixpkgs/pull/510147#issuecomment-4249551275

So I guess `fetchpatch2` is not an improvement in the strictest sense, we could still use `fetchpatch`. I didn't realise this before thanks for pointing to the above.

For this pr I think we can live with `fetchpatch2`+`full_index`.
