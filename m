From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: make --cap-lints configurable
Date: Mon, 23 Mar 2026 16:49:42 +0000
Message-ID: <502704.rc2976278478@nixpkgs.nixlore.dev>
In-Reply-To: <502704.patch.a523dd74ac01@nixpkgs.nixlore.dev>
References: <502704@nixpkgs.nixlore.dev> <502704.patch.a523dd74ac01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502704#discussion_r2976278478
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -842,6 +842,16 @@ general. A number of other parameters can be overridden:
>    (hello { }).override { extraRustcOpts = "-Z debuginfo=2"; }
>    ```
>  
> +- The lint level cap passed to `rustc` (`allow` by default, which
> +  silences all lints). Because `rustc` only honours the first
> +  `--cap-lints` it receives, this cannot be changed via
> +  `extraRustcOpts`; use this attribute instead. Useful when wrapping
> +  `rustc` with `clippy-driver`:

> Useful when wrapping `rustc` with `clippy-driver`

Is that right? Our passing of `--cap-lints` only affects the explicit `rustc` calls by `buildRustCrate`, and wouldn't affect "external" invocations of `clippy-driver`.
