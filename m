From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.qtile{,-extras}: 0.34.0 -> 0.34.1
Date: Thu, 25 Dec 2025 10:07:49 +0000
Message-ID: <470821.rc2646824574@nixpkgs.nixlore.dev>
In-Reply-To: <470821.patch.974b5bb22b9e@nixpkgs.nixlore.dev>
References: <470821@nixpkgs.nixlore.dev> <470821.patch.974b5bb22b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470821#discussion_r2646824574
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -21,28 +24,39 @@
> [...]
> +    hash = "sha256-CtmTZmUQlqkDPd++n3fPbRB4z1NA4ZxnmIR84IjsURw=";
>    };
>  
> +  patches = [
> +    # Remove unpack of widget.eval call in tests
> +    # https://github.com/elParaguayo/qtile-extras/pull/460
> +    (fetchpatch {
> +      url = "https://github.com/elParaguayo/qtile-extras/commit/359964520a9dcd2c7e12680bfc53e359d74c489b.patch?full_index=1";

Just FYI, the `?full_index=1` suffix makes no difference to the actual patch that is being applied, thanks to `fetchpatch` sanitizing the patch to a simple diff (that's way also the `.diff` prefix works the same).
