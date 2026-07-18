From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msnap: init at 0.6.1
Date: Sat, 18 Jul 2026 21:51:47 +0000
Message-ID: <543252.rc3609259403@nixpkgs.nixlore.dev>
In-Reply-To: <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
References: <543252@nixpkgs.nixlore.dev> <543252.patch.2dd825f6652d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543252#discussion_r3609259403
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msnap/package.nix b/pkgs/by-name/ms/msnap/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    hash = "sha256-d6druPJFtUgyDpPShC1PVFbbRUQjmYIOeAMMCeYXXuE=";
> +  };
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +  buildInputs = [ bashNonInteractive ];
> +
> +  dontConfigure = true;
> +

```suggestion

  makeFlags = [
    "PREFIX=$(out)"
    "SYSCONFDIR=$(out)/etc/xdg"
    "LOCALSTATEDIR=$(out)/var/lib"
  ];

```
These flags will be passed to all invocations of `make`.  The `BINDIR` and `DATADIR` variables will be set to the correct values by the [Makefile](https://github.com/xtheeq/msnap/blob/eda83d08ba68330d66aa6c9b99cd2b04e465232f/Makefile).
