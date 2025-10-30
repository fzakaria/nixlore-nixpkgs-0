From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaleido: enable tests on darwin
Date: Thu, 30 Oct 2025 17:18:22 +0000
Message-ID: <456269.rc2478916039@nixpkgs.nixlore.dev>
In-Reply-To: <456269.rc2476098904@nixpkgs.nixlore.dev>
References: <456269@nixpkgs.nixlore.dev> <456269.rc2476098904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456269#discussion_r2478916039
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaleido/tests.nix b/pkgs/development/python-modules/kaleido/tests.nix
> @@ -1,15 +1,19 @@
> [...]
> -  pandas,
>    kaleido,
>  }:
>  
> +# NOTE: This prints warnings:
> +#     /nix/store/...-tests.py:11: DeprecationWarning:
> +#     Support for Kaleido versions less than 1.0.0 is deprecated and will be removed after September 2025.
> +#     Please upgrade Kaleido to version 1.0.0 or greater (`pip install 'kaleido>=1.0.0'` or `pip install 'plotly[kaleido]'`).

Yes, it is fine in general to ignore warnings from Python tests. But this particular warning says "this test will break soon unless you package a newer `kaleido`", which is very relevant for us!
