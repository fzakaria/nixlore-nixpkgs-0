From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.obspy: 1.4.2-unstable-2025-08-21 -> 1.5.1
Date: Wed, 16 Sep 2026 20:59:52 +0000
Message-ID: <563593.rc4030729601@nixpkgs.nixlore.dev>
In-Reply-To: <563593.rc4021036054@nixpkgs.nixlore.dev>
References: <563593@nixpkgs.nixlore.dev> <563593.rc4021036054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563593#discussion_r4030729601
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/obspy/default.nix b/pkgs/development/python-modules/obspy/default.nix
> @@ -40,18 +56,54 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    ''
> +      cd "$TMPDIR"
> +    '';
> +
> +  pytestFlags = [
> +    "--pyargs"
> +    "obspy"
> +  ];

Yet another trick to avoid `pytest` from using the local sources.
I tried the usual `rm`-based tricks but only this combination ended up working.
