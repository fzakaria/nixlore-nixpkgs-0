From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: fix build on x86_64-darwin
Date: Wed, 08 Oct 2025 17:37:31 +0000
Message-ID: <449790.rc2414577080@nixpkgs.nixlore.dev>
In-Reply-To: <449790.patch.71c96469496a@nixpkgs.nixlore.dev>
References: <449790@nixpkgs.nixlore.dev> <449790.patch.71c96469496a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449790#discussion_r2414577080
X-GitHub-Login: RossSmyth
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


```suggestion
  env.NIX_LDFLAGS = lib.optionals (with stdenv.hostPlatform; isDarwin && isx86_64) [
```
