From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pagefind: update wasm-bindgen-cli dependency to the latest version
Date: Fri, 10 Oct 2025 09:39:11 +0000
Message-ID: <450285.rc2419106723@nixpkgs.nixlore.dev>
In-Reply-To: <450285.rc2418976659@nixpkgs.nixlore.dev>
References: <450285@nixpkgs.nixlore.dev> <450285.rc2418976659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450285#discussion_r2419106723
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -12,7 +12,7 @@
>    python3,
>    rustc,
>    versionCheckHook,
> -  wasm-bindgen-cli_0_2_92,
> +  wasm-bindgen-cli,

I was thinking about that. 
For most packages when a dependency is updated that breaks the build, it's expected fix those build failures individually.
Why is wasm-bindgen-cli an exception and we are keeping multiple versions in tree? Although I understand that having to patch the applications that depend on wasm-bindgen-cli every time it is updated, can create a maintenance burden.

Maybe it would be better to update every package to 0_2_100, to keep the number of versions to a minimum? 

Another question that might be off topic, there's a packaged called teleport that has 3 versions. Each one is using a different version of wasm-bindgen-cli. Can we investigate to see if it's necessary to keep every version of teleport? if so, can we patch the wasm-bindgen-cli there?
