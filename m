From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: set PYTHONPATH so subprocesses can find dependencies
Date: Tue, 20 Oct 2026 03:30:31 +0000
Message-ID: <575605.rc4321176508@nixpkgs.nixlore.dev>
In-Reply-To: <575605.rc4312058532@nixpkgs.nixlore.dev>
References: <575605@nixpkgs.nixlore.dev> <575605.rc4312058532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575605#discussion_r4321176508
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -239,7 +241,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +  makeWrapperArgs = [
> +    "--set FRONTEND_BUILD_DIR ${frontend}/share/open-webui"
> +    # Subprocesses spawned at runtime (e.g. the RRULE parser) do not inherit
> +    # the Python path configured via site.addsitedir in the wrapper, causing
> +    # ImportErrors and silent failures (e.g. "Invalid RRULE: ").  Expose the
> +    # complete runtime dependency tree as PYTHONPATH so child processes can
> +    # find all required modules.  See https://github.com/NixOS/nixpkgs/issues/574466
> +    "--set PYTHONPATH ${python3Packages.makePythonPath pyDeps}"

That seems to be the case, and is fixed by https://github.com/NixOS/nixpkgs/pull/575801
