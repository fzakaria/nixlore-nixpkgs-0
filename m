From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byterover-cli: init at 3.16.1
Date: Sun, 21 Jun 2026 04:42:40 +0000
Message-ID: <533625.rc3447916272@nixpkgs.nixlore.dev>
In-Reply-To: <533625.patch.05e303e5c0b0@nixpkgs.nixlore.dev>
References: <533625@nixpkgs.nixlore.dev> <533625.patch.05e303e5c0b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533625#discussion_r3447916272
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byterover-cli/package.nix b/pkgs/by-name/by/byterover-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  buildInputs = [ stdenv.cc.cc.lib ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/lib/byterover $out/bin
> +    tar xzf $src -C $out/lib/byterover --strip-components=1
> +    chmod +x $out/lib/byterover/bin/brv

```suggestion
    mkdir -p $out/{lib,bin}
    cp -r . $out/lib/byterover
```
`tar xzf` is unnecessary here, `unpackPhase` already handles extraction.
