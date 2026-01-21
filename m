From: "user27182" <user27182@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvista: fix python 3.14 compatibility
Date: Wed, 21 Jan 2026 15:46:40 +0000
Message-ID: <480298.c3779021556@nixpkgs.nixlore.dev>
In-Reply-To: <480298@nixpkgs.nixlore.dev>
References: <480298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480298#issuecomment-3779021556
X-GitHub-Login: user27182
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The upstream patch from PR #8102 doesn't apply cleanly to version
> 
> 0.46.4.
> 
> Created a local patch that:
> 
>   - Converts Union to | syntax (PEP 604)
> 
>   - Adds TypeAlias annotations (PEP 613)
> 
>   - Removes dynamic __doc__ assignments on type aliases

Hello, I am a PyVista maintainer. Just wanted to point out that the only real compatibility issue for Python 3.14 is the use of `__doc__` setters on `Union` types.

These setters were removed and patched into PyVista 0.46.5. I am not familiar with how the nix ecosystem operates, but is it possible to simply use `0.46.5` directly without custom patches? 

See the diff: https://github.com/pyvista/pyvista/compare/v0.46.4...v0.46.5
