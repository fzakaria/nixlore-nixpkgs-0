From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix Python 3.14 support, drop broken marker
Date: Mon, 17 Aug 2026 21:49:50 +0000
Message-ID: <551898.rc3799069177@nixpkgs.nixlore.dev>
In-Reply-To: <551898.rc3799066632@nixpkgs.nixlore.dev>
References: <551898@nixpkgs.nixlore.dev> <551898.rc3799066632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551898#discussion_r3799069177
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
> @@ -41,8 +41,20 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    # applicable to 2.13.6 (that PR also touches CI/test-infra and a lazy
> +    # __annotations__ code path pybind11#5646 added after 2.13.6, neither of
> +    # which apply here):
> +    # - 3.14 removed _Py_fopen_obj.
> +    # - 3.14 reworded TypeError's unhashable-type message so it's embedded
> +    #   mid-message instead of leading it; pybind11's actual behavior (raise
> +    #   TypeError mentioning "unhashable type") is unchanged, only the exact
> +    #   wording moved, so loosen the test's assertion to a substring check.

Also, couldn't we use `fetchpatch`+ `excludes`/`includes`?
