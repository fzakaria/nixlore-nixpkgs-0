From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Sun, 29 Mar 2026 22:43:15 +0000
Message-ID: <502031.rc3006878474@nixpkgs.nixlore.dev>
In-Reply-To: <502031.rc2977315979@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.rc2977315979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3006878474
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -65,8 +82,9 @@ python3.pkgs.buildPythonPackage rec {
>        reduces costs and improves performance.
>      '';
>      homepage = "https://github.com/robusta-dev/krr";
> -    changelog = "https://github.com/robusta-dev/krr/releases/tag/v${src.rev}";
> +    changelog = "https://github.com/robusta-dev/krr/releases/tag/${src.tag}";
>      license = lib.licenses.mit;
> +    broken = lib.versionAtLeast python3.pkgs.pydantic.version "2";

You're right, `overrideScope` is the way to go. Turns out prometrix handles both pydantic v1 and v2. It uses a `try: from pydantic.v1 import ...` / `except: from pydantic import ...` shim ([`prometheus_config.py`](https://github.com/robusta-dev/prometrix/blob/e84d6639226aea5f9ef1ea565d1932bf29807344/prometrix/models/prometheus_config.py#L5-L8)). The pydantic v1 requirement is in krr itself.

Switched krr to `python3Packages.overrideScope` pinning `pydantic` to `pydantic_1`, removed the `broken` flag, and dropped `disabled = pythonAtLeast "3.14"` from prometrix since it doesn't need it.

The scope override forces source rebuilds of transitive deps, which hit two unrelated test failures: yarl's `test_pydantic.py` (expects v2 APIs) and django's `test_media_root_pathlib` (sandbox issue). Added targeted overrides for both.
