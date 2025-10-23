From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macvim: 179 -> 181
Date: Thu, 23 Oct 2025 11:48:42 +0000
Message-ID: <454837.rc2454856392@nixpkgs.nixlore.dev>
In-Reply-To: <454837.patch.f20cb87b0a86@nixpkgs.nixlore.dev>
References: <454837@nixpkgs.nixlore.dev> <454837.patch.f20cb87b0a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454837#discussion_r2454856392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -149,9 +170,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    postConfigure = ''
>      substituteInPlace src/auto/config.mk \
> -      --replace " -L${stdenv.cc.libc}/lib" "" \
> -      --replace " -L${darwin.libunwind}/lib" "" \
> -      --replace " -L${libiconv}/lib" ""
> +      --replace-warn " -L${stdenv.cc.libc}/lib" "" \
> +      --replace-warn " -L${darwin.libunwind}/lib" "" \
> +      --replace-warn " -L${libiconv}/lib" ""

```suggestion
      --replace-fail " -L${stdenv.cc.libc}/lib" "" \
      --replace-fail " -L${darwin.libunwind}/lib" "" \
      --replace-fail " -L${libiconv}/lib" ""
```
we probably want to fail to build if anything about this changes
