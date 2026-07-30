From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiki: init at 0.8.2
Date: Thu, 30 Jul 2026 01:47:44 +0000
Message-ID: <546353.rc3679318810@nixpkgs.nixlore.dev>
In-Reply-To: <546353.patch.15ef2749417c@nixpkgs.nixlore.dev>
References: <546353@nixpkgs.nixlore.dev> <546353.patch.15ef2749417c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546353#discussion_r3679318810
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shiki/package.nix b/pkgs/by-name/sh/shiki/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    # shiki's own cross-platform release binaries, built outside nixpkgs);
> +    # this overrides openssl-sys's build.rs to link nixpkgs' own openssl
> +    # instead of compiling OpenSSL from source (same as nixpkgs' gitui
> +    # package, which hits the identical git2 vendored-openssl situation).
> +    OPENSSL_NO_VENDOR = 1;
> +    # syntect's default features pull in onig_sys (the oniguruma C library)
> +    # for regex-onig; this links nixpkgs' oniguruma via pkg-config instead
> +    # of compiling its own bundled copy (same as nixpkgs' atac package).

```suggestion
    # git2 hardcodes the vendored-openssl feature
    OPENSSL_NO_VENDOR = 1;
    # syntect's default features pull in onig_sys
```
these are similarly verbose for what they are
