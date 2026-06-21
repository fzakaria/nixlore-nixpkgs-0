From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byterover-cli: init at 3.16.1
Date: Sun, 21 Jun 2026 06:10:46 +0000
Message-ID: <533625.rc3447990898@nixpkgs.nixlore.dev>
In-Reply-To: <533625.rc3447983975@nixpkgs.nixlore.dev>
References: <533625@nixpkgs.nixlore.dev> <533625.rc3447983975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533625#discussion_r3447990898
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byterover-cli/package.nix b/pkgs/by-name/by/byterover-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  buildInputs = [ stdenv.cc.cc.lib ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/lib/byterover $out/bin
> +    tar xzf $src -C $out/lib/byterover --strip-components=1
> +    chmod +x $out/lib/byterover/bin/brv
> +    ln -sf $out/lib/byterover/bin/brv $out/bin/brv

I'm not sure whether we need to use nodejs from nixpkgs and remove the bundled nodejs from upstream. While this would reduce the closure size and ensure a working runtime, it may introduce compatibility issues.
