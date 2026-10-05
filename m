From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Mon, 05 Oct 2026 22:53:34 +0000
Message-ID: <570621.rc4189700612@nixpkgs.nixlore.dev>
In-Reply-To: <570621.rc4189095375@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.rc4189095375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4189700612
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -101,30 +101,78 @@ let
> [...]
> +  # When buildPython* is called,
> +  # convert { disabled = true; } to meta.problems.unsupportedPython
> +  # and remove the disabled argument.
> +  # This ensure that <pkg>.overridePythonAttrs can remediate `{ disabled = true; }`
> +  # by removing `unsupportedPython` from `meta.problems`.
> +  disabledArgsToMetaProblems =
> +    args:
> +    removeAttrs (

Not sure if `argsWithoutDisabled` is proper, or should I just inline `removeAttrs`.
