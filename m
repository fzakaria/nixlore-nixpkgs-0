From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: skip sandbox-violating test on darwin
Date: Mon, 21 Jul 2025 01:50:31 +0000
Message-ID: <426987.rc2218063395@nixpkgs.nixlore.dev>
In-Reply-To: <426987.patch.d66e41d50fb4@nixpkgs.nixlore.dev>
References: <426987@nixpkgs.nixlore.dev> <426987.patch.d66e41d50fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426987#discussion_r2218063395
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
> @@ -128,24 +128,30 @@ buildPythonPackage rec {
> [...]
> +      "test_threading_single_thread_safe"
> +      "test_threading_property_caching"
> +      "test_threading_atomic_cached_property_different_instances"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # Sandbox violation:
> +      # PermissionError: [Errno 1] Operation not permitted: '/Library/Frameworks/Python.framework/Versions'
> +      "test_find_all"

Does this reveal a problem with an absolute path that we should substitute?
