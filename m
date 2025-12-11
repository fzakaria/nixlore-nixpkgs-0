From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pysaml2
Date: Thu, 11 Dec 2025 00:54:21 +0000
Message-ID: <469563.c3639565637@nixpkgs.nixlore.dev>
In-Reply-To: <469563@nixpkgs.nixlore.dev>
References: <469563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469563#issuecomment-3639565637
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add configuration for matrix-synapse
> 
> this has a dependency of pysaml2

Only if you configure `services.matrix-synapse.settings.saml2_config`.
And then you have to build your system with `NIXPKGS_ALLOW_BROKEN=1` because `python3Packages.pysaml2` was explicitly marked broken in https://github.com/NixOS/nixpkgs/pull/452743.
We need upstream to fix https://github.com/IdentityPython/pysaml2/issues/947.
