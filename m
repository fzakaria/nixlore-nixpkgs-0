From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: unbreak darwin
Date: Wed, 18 Nov 2026 21:30:56 +0000
Message-ID: <590037.rc4621127120@nixpkgs.nixlore.dev>
In-Reply-To: <590037.patch.e64e7ef26784@nixpkgs.nixlore.dev>
References: <590037@nixpkgs.nixlore.dev> <590037.patch.e64e7ef26784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590037#discussion_r4621127120
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
> @@ -24,57 +24,63 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +      python-telegram-bot
> +      boto3
> +      matrix-nio
> +      subliminal
> +
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      cryptography

Why not add cryptography unconditionally? It’s an unconditional dependency in flexget’s pyproject.toml.

Right now Linux doesn’t fail because python3Packages.paramiko (in nativeCheckInputs) depends on cryptography and tests are enabled on Linux, so the Linux runtime closure is missing it too. If you enable tests on darwin, it finds cryptography and goes on to fail at the tests that need /etc/localtime (a fix isn’t straightforward and involves too many tests unfortunately).
