From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.virtualenv: make seeded pip prefer the system CA bundle
Date: Wed, 28 Oct 2026 16:44:25 +0000
Message-ID: <576573.rc4403433008@nixpkgs.nixlore.dev>
In-Reply-To: <576573.patch.933c14f9cb7d@nixpkgs.nixlore.dev>
References: <576573@nixpkgs.nixlore.dev> <576573.patch.933c14f9cb7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576573#discussion_r4403433008
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
> @@ -28,6 +29,18 @@ buildPythonPackage rec {
>      hash = "sha256-8LOmA1Mhfqbl3hsGZa8tQutjfjEVeDlpOKyVut5rDVI=";
>    };
>  
> +  # Make the pip seeded into each venv prefer the system CA bundle over its vendored certifi.

Why don't we apply [our certifi patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/certifi/env.patch) to the vendored certifi?
