From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandbox-runtime: init at 0.0.43
Date: Fri, 27 Mar 2026 20:44:44 +0000
Message-ID: <504139.rc3003131045@nixpkgs.nixlore.dev>
In-Reply-To: <504139.rc3003049562@nixpkgs.nixlore.dev>
References: <504139@nixpkgs.nixlore.dev> <504139.rc3003049562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504139#discussion_r3003131045
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +      ++ lib.optionals stdenv.hostPlatform.isLinux [
> +        bubblewrap
> +        socat
> +      ];
> +    in
> +    ''
> +      wrapProgram $out/bin/srt \
> +        --set PATH ${lib.makeBinPath runtimeDeps}

It shouldn't, but your're right, there's no reason to prevent it from calling other programs.
