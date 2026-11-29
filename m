From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicad-netlist-reader: init at 7.0.1
Date: Sun, 29 Nov 2026 18:47:59 +0000
Message-ID: <497957.rc4732676233@nixpkgs.nixlore.dev>
In-Reply-To: <497957.rc4718270635@nixpkgs.nixlore.dev>
References: <497957@nixpkgs.nixlore.dev> <497957.rc4718270635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497957#discussion_r4732676233
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kicad-netlist-reader/default.nix b/pkgs/development/python-modules/kicad-netlist-reader/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "build-backed" "build-backend"
> +  ''; # There is a typo error in the source code

What I mean here is that `nixpkgs` **should not** be responsible for maintaining fixes that can reasonably **be addressed upstream**.

Our primary responsibility as package maintainers is to package and integrate software, **not to maintain downstream fixes indefinitely**.

By submitting the fix upstream and referencing it here using `fetchpatch`, we:

- Benefit the entire upstream ecosystem, not just Nixpkgs users.
- Avoid introducing unnecessary downstream maintenance burden.
- Provide a clear and traceable reference to the original fix.
- Make it easier to identify when the patch is no longer needed following an upstream release.

In this particular case, we are dealing with a simple typo in the upstream source code, rather than a Nix-specific packaging issue.

Of course, maintaining downstream fixes is sometimes necessary, but whenever a fix is applicable upstream, contributing it back should be our preferred approach.
