From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sncli: init at 0.4.4
Date: Tue, 22 Jul 2025 13:48:26 +0000
Message-ID: <427228.rc2222602659@nixpkgs.nixlore.dev>
In-Reply-To: <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev> <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228#discussion_r2222602659
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/sncli/package.nix b/pkgs/by-name/sn/sncli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  dependencies = with python3Packages; [
> +    urwid
> +    requests
> +    simperium3
> +    setuptools
> +  ];

I'll be a bit strict here, but since this is your first PR in the Nix project, I’d like to ensure everything is clear from the beginning.

As you may have noticed, `nixpkgs` is a massive codebase, and maintaining something of this scale requires adherence to certain conventions. Some of these are explicitly documented in the guidelines, while others are more implicit—such as the one I’m about to mention.

Attributes within a derivation are typically ordered in a way that reflects a natural reading flow. By "natural", I mean something along the lines of:

1. **Base**

   - `pname`, `version`, `pyproject`

2. **Source**

   - `src`, `patches`

3. **Build system**

   - `build-system`

4. **Dependencies**

   - `dependencies`

5. **Tests**

   - `pythonImportsCheck`
   - `doCheck`

6. **Meta**

This is the general structure followed by most Python derivations in the repository (with a few additional fields I haven’t listed here).

It would be great if your package could follow this same structure.

Again, if you're ever unsure, feel free to refer to other Python modules in the repo—they’re usually good reference points.
