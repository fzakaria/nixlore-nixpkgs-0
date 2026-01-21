From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo c setup hook
Date: Wed, 21 Jan 2026 17:56:28 +0000
Message-ID: <482280.rc2713711510@nixpkgs.nixlore.dev>
In-Reply-To: <482280.rc2713407777@nixpkgs.nixlore.dev>
References: <482280@nixpkgs.nixlore.dev> <482280.rc2713407777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482280#discussion_r2713711510
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-c/setup-hook.sh b/pkgs/by-name/ca/cargo-c/setup-hook.sh
> @@ -0,0 +1,155 @@
> [...]
> +
> +if [ -z "${dontUseCargocCheck-}" ]; then
> +    postCheckHooks+=(cargocCheckHook)
> +fi
> +
> +if [ -z "${dontUseCargocInstall-}" ]; then
> +    postInstallHooks+=(cargocInstallHook)
> +fi

That was my initial approach, yes. The issue with doing that is that some crates want to invoke both `cargo build` and `cargo cbuild` at the same time (like they do in rav1e package). Overriding `buildPhase` would prevent non-capi code from being built.
