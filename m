From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: use RUSTFLAGS instead of platform specific flags
Date: Tue, 25 Nov 2025 17:14:31 +0000
Message-ID: <464981.rc2560807003@nixpkgs.nixlore.dev>
In-Reply-To: <464981.rc2560717383@nixpkgs.nixlore.dev>
References: <464981@nixpkgs.nixlore.dev> <464981.rc2560717383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464981#discussion_r2560807003
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcosmicAppHook/libcosmic-app-hook.sh b/pkgs/by-name/li/libcosmicAppHook/libcosmic-app-hook.sh
> @@ -15,7 +15,11 @@ libcosmicAppVergenHook() {
> [...]
>  libcosmicAppLinkerArgsHook() {
>    # Force linking to certain libraries like libEGL, which are always dlopen()ed
> -  local flags="CARGO_TARGET_@cargoLinkerVar@_RUSTFLAGS"
> +  # local flags="CARGO_TARGET_@cargoLinkerVar@_RUSTFLAGS"
> +
> +  # Temporarily use this simpler solution, it should work for simple cross compilation
> +  # https://github.com/NixOS/nixpkgs/issues/464392
> +  local flags="RUSTFLAGS"

> If the --target flag (or [build.target](https://doc.rust-lang.org/cargo/reference/config.html#buildtarget)) is used, then the flags will only be passed to the compiler for the target. Things being built for the host, such as build scripts or proc macros, will not receive the args. Without --target, the flags will be passed to all compiler invocations (including build scripts and proc macros) because dependencies are shared. If you have args that you do not want to pass to build scripts or proc macros and are building for the host, pass --target with the [host triple](https://doc.rust-lang.org/cargo/appendix/glossary.html#target).

Okay, so we just end up with extra linkage on build scripts and proc macros.  That would still be best avoided, and so we should still be using the target-specific variables across the board once we figure out how to make them work again, but it's not urgent.
