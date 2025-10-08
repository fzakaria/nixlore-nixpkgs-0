From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: fix build on x86_64-darwin
Date: Wed, 08 Oct 2025 18:29:54 +0000
Message-ID: <449790.rc2414696261@nixpkgs.nixlore.dev>
In-Reply-To: <449790.rc2414577080@nixpkgs.nixlore.dev>
References: <449790@nixpkgs.nixlore.dev> <449790.rc2414577080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449790#discussion_r2414696261
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
> @@ -22,6 +22,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    # Requires nightly features
>    env.RUSTC_BOOTSTRAP = 1;
>  
> +  # Without -headerpad, the following error occurs on x86_64-darwin
> +  # error: install_name_tool: changing install names or rpaths can't be redone for: ... because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
> +  NIX_LDFLAGS = lib.optionals (with stdenv.hostPlatform; isDarwin && isx86_64) [

Does `env` accept a list? We usually set it to a string.
If it cannot take a list, then using `lib.optionals` is probably incorrect; consider using `lib.optionalString`.
I am not sure if that change improves the code.

```
       error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `NIX_LDFLAGS` attribute is of type list.
```
