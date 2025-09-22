From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Mon, 22 Sep 2025 07:28:05 +0000
Message-ID: <442479.rc2366967962@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#discussion_r2366967962
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/setup-hook.sh b/pkgs/development/interpreters/python/setup-hook.sh
> @@ -24,3 +24,9 @@ export PYTHONHASHSEED=0;
>  # Determinism. Whenever Python is included, it should not check user site-packages.
>  # This option is only relevant when the sandbox is disabled.
>  export PYTHONNOUSERSITE=1;
> +
> +# Prefer array flags via CMAKE_FLAGS_NL; fall back to legacy cmakeFlags.
> +if [ "${cmakeFlagsArray+x}" = x ] && ((${#cmakeFlagsArray[@]})); then
> +  export CMAKE_FLAGS_NL
> +  CMAKE_FLAGS_NL="$(printf '%s\n' "${cmakeFlagsArray[@]}")"

This`CMAKE_FLAGS_NL` is, I think, populated at hook loading time which might be before the cmake hook happens to load but surely before any hooks, including e.g. `preConfigureHooks`, "execute", which is also a synchronization issue of sorts.

You could of course balance this by also moving this line to `preConfigureHooks`, but you see how that's still substantial work that's not solving the root cause, and despite this cost it'd still be fragile and risk executing in the wrong order
