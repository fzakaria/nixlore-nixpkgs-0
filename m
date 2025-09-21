From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.arelle: 2.30.25 -> 2.37.59
Date: Sun, 21 Sep 2025 16:24:03 +0000
Message-ID: <444607.rc2366297219@nixpkgs.nixlore.dev>
In-Reply-To: <444607.patch.b3a2805da041@nixpkgs.nixlore.dev>
References: <444607@nixpkgs.nixlore.dev> <444607.patch.b3a2805da041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444607#discussion_r2366297219
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle/test-cli.nix b/pkgs/development/python-modules/arelle/test-cli.nix
> @@ -0,0 +1,119 @@
> [...]
> +    arelleCmdLine --about --disablePersistentConfig 2>&1 | grep "An open source XBRL platform" > /dev/null
> +
> +    ${lib.optionalString arelle.hasGUI ''
> +      # Test executables exist and are accessible
> +      if [ -f "${lib.getBin arelle}/bin/arelleGUI" ]; then
> +        test -x "${lib.getBin arelle}/bin/arelleGUI"
> +      fi
> +    ''}

I've made ofborg discover both `arelle` and `arelle-headless` tests on `arelle` and I've kept this for the GUI package, because we don't have a real GUI test yet.
It basically tests our `gui` parameter handling a bit.

It's the only remaining executable bit check.
