From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add upmpdcli (and dependencies)
Date: Sun, 05 Oct 2025 04:23:05 +0000
Message-ID: <438210.rc2404267277@nixpkgs.nixlore.dev>
In-Reply-To: <438210.patch.be7172b965c1@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev> <438210.patch.be7172b965c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210#discussion_r2404267277
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upmpdcli/package.nix b/pkgs/by-name/up/upmpdcli/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    expat
> +    libmpdclient
> +    libmicrohttpd
> +    jsoncpp
> +    makeWrapper
> +    python3
> +    recoll'
> +  ];

You should split these into the dependencies needed for the machine building the program and the ones needed for the machine running the program. Maybe something like this (but I haven't tested, so it might be different). Removed `recoll'`, since it seems to be added when the application gets wrapped.

```suggestion
  nativeBuildInputs = [
    autoreconfHook
    pkg-config
    makeWrapper
    python3
  ];

  buildInputs = [
    jsoncpp
    libmpdclient
    libmicrohttpd
    libupnpp
    libnpupnp
    expat
    curl
  ];
```
