From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: per arch derivation
Date: Wed, 20 Aug 2025 16:19:06 +0000
Message-ID: <434672.c3207066681@nixpkgs.nixlore.dev>
In-Reply-To: <434672@nixpkgs.nixlore.dev>
References: <434672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434672#issuecomment-3207066681
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @frontear
> 
> 
> 
> the `debugpy` extensions contains binaries only in the fully vendored pydevd and it seems that regardless of platform it delivers everything, dylib, so, exes...  with a notable exception of aarch64. So to me it doesn't seem that package needs per arch derivations.
> 
> 
> 
> I never used it so if it doesn't work there may be a different reason.

It's not strictly for that reason alone, it's also that if you don't specify a platform, the src FOD might end up downloading a different zip and erroneously report a hash mismatch. It's a bit hard to consistently reproduce but it is possible. Try something like `nix build nixpkgs#vscode-extensions.ms-python.debugpy.src --rebuild`. (can also see this: https://github.com/NixOS/nixpkgs/issues/197682)
