From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sv-lang: 7.0 -> 9.1
Date: Fri, 17 Oct 2025 14:03:19 +0000
Message-ID: <452145.rc2440143902@nixpkgs.nixlore.dev>
In-Reply-To: <452145.patch.f18df57364f4@nixpkgs.nixlore.dev>
References: <452145@nixpkgs.nixlore.dev> <452145.patch.f18df57364f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452145#discussion_r2440143902
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
> @@ -11,28 +11,29 @@
> [...]
>  
>    cmakeFlags = [
>      # fix for https://github.com/NixOS/nixpkgs/issues/144170
>      "-DCMAKE_INSTALL_INCLUDEDIR=include"
>      "-DCMAKE_INSTALL_LIBDIR=lib"
>  
> -    "-DSLANG_INCLUDE_TESTS=${if doCheck then "ON" else "OFF"}"
> +    "-DSLANG_INCLUDE_TESTS=${if finalAttrs.doCheck then "ON" else "OFF"}"

```suggestion
    "-DSLANG_INCLUDE_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
```

See https://github.com/NixOS/nixpkgs/issues/272978#issue-2033202068. LGTM otherwise.
