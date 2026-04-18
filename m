From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atasm: 1.29 -> 1.30
Date: Sat, 18 Apr 2026 16:20:47 +0000
Message-ID: <503351.rc3105467457@nixpkgs.nixlore.dev>
In-Reply-To: <503351.patch.2d43a5fe9819@nixpkgs.nixlore.dev>
References: <503351@nixpkgs.nixlore.dev> <503351.patch.2d43a5fe9819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503351#discussion_r3105467457
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atasm/package.nix b/pkgs/by-name/at/atasm/package.nix
> @@ -55,6 +53,16 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    make "''${makeFlagsArray[@]}" test
> +
> +    runHook postCheck
> +  '';

```suggestion
```
the checkPhase does this by default AFAICT, no need to explicitly specify it here. see: https://github.com/NixOS/nixpkgs/blob/9a412ee07a1af4b03947947a88e8217b098e0dfa/pkgs/stdenv/generic/setup.sh#L1530
