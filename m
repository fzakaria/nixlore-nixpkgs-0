From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Sun, 03 May 2026 22:13:26 +0000
Message-ID: <514826.rc3178848770@nixpkgs.nixlore.dev>
In-Reply-To: <514826.patch.c4b0fa64b33a@nixpkgs.nixlore.dev>
References: <514826@nixpkgs.nixlore.dev> <514826.patch.c4b0fa64b33a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514826#discussion_r3178848770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,97 +1,163 @@
> [...]
> +
> +        LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +        BINDGEN_EXTRA_CLANG_ARGS =
> +          let
> +            clangInclude = "${llvmPackages.libclang.lib}/lib/clang";
> +            ver = lib.versions.major llvmPackages.release_version;
> +          in
> +          "-I${clangInclude}/${ver}/include";

```suggestion
        BINDGEN_EXTRA_CLANG_ARGS = "-I${llvmPackages.libclang.lib}/lib/clang/${lib.versions.major llvmPackages.release_version}/include";
```
