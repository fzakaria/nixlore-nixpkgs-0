From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Thu, 15 Jan 2026 06:17:47 +0000
Message-ID: <477208.rc2693127045@nixpkgs.nixlore.dev>
In-Reply-To: <477208.rc2676315707@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.rc2676315707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2693127045
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -418,6 +418,7 @@ lib.extendMkDerivation {
>            optional-dependencies
>            ;
>          updateScript = nix-update-script { };
> +        ${if attrs.stdenv or null != null then "__stdenvPythonCompat" else null} = attrs.stdenv;

I remove the `stdenv` argument from `args` whether it is plain or unfixed.

We don't need the `result.__stdenvPythonCompat != result.stdenv` then.
