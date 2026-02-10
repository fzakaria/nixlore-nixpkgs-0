From: "prophetofxenu" <prophetofxenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Tue, 10 Feb 2026 23:28:10 +0000
Message-ID: <488386.rc2790764048@nixpkgs.nixlore.dev>
In-Reply-To: <488386.rc2786459524@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev> <488386.rc2786459524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2790764048
X-GitHub-Login: prophetofxenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyedbglib/default.nix b/pkgs/development/python-modules/pyedbglib/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  wheel,
> +
> +  cython,
> +  hidapi,
> +  pyserial,
> +}:
> +
> +buildPythonPackage {

I tried implementing this by looking at how pymbolic does finalAttrs. I was able to implement the optional-dependencies part, but overriding the version is trickier. Both repos don't actually publish tags for versions which is why I had to reference the commit hash instead. There's a separate commit for each version. Is it okay to leave it as is for now, and I'll see if I can persuade the maintainers of the repo to add tags so the override can work?
