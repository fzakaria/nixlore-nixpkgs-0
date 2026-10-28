From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.virtualenv: make seeded pip prefer the system CA bundle
Date: Wed, 28 Oct 2026 16:44:47 +0000
Message-ID: <576573.rc4403437039@nixpkgs.nixlore.dev>
In-Reply-To: <576573.patch.933c14f9cb7d@nixpkgs.nixlore.dev>
References: <576573@nixpkgs.nixlore.dev> <576573.patch.933c14f9cb7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576573#discussion_r4403437039
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
> @@ -28,6 +29,18 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  # Make the pip seeded into each venv prefer the system CA bundle over its vendored certifi.
> +  # virtualenv checks each bundled wheel against BUNDLE_SHA256, so update the hash too.
> +  postPatch = ''
> +    for whl in src/virtualenv/seed/wheels/embed/pip-*.whl; do
> +      old=$(sha256sum "$whl" | cut -d' ' -f1)
> +      ${python.pythonOnBuildForHost.interpreter} ${../../interpreters/python/cpython/ensurepip-certifi.py} \

Why is this file not in `.`?
