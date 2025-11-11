From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: re-add at 2.20.1
Date: Tue, 11 Nov 2025 00:16:18 +0000
Message-ID: <459877.rc2512391123@nixpkgs.nixlore.dev>
In-Reply-To: <459877.patch.79f5ae037d6d@nixpkgs.nixlore.dev>
References: <459877@nixpkgs.nixlore.dev> <459877.patch.79f5ae037d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459877#discussion_r2512391123
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/findimagedupes/package.nix b/pkgs/by-name/fi/findimagedupes/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    # build manpage
> +    ${perl}/bin/pod2man findimagedupes > findimagedupes.1
> +    runHook postBuild
> +  ";
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D -m 755 findimagedupes $out/bin/findimagedupes

Use `installBin` instead.
