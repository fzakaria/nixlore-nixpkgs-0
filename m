From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verible: fix darwin hash
Date: Mon, 08 Sep 2025 02:43:38 +0000
Message-ID: <441058.rc2329012720@nixpkgs.nixlore.dev>
In-Reply-To: <441058.patch.8b3c7ecd5006@nixpkgs.nixlore.dev>
References: <441058@nixpkgs.nixlore.dev> <441058.patch.8b3c7ecd5006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441058#discussion_r2329012720
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
> @@ -53,7 +53,7 @@ buildBazelPackage rec {
>        {
>          aarch64-linux = "sha256-jgh+wEqZba30MODmgmPoQn1ErNmm40d16jB/kE2jYPg=";
>          x86_64-linux = "sha256-kiI/LX0l9ERxItsqiAyl+BP3QnLr0Ly2YVb988M4jVs=";
> -        aarch64-darwin = "sha256-bkw4ErWYblzr3lQhoXSBqIBHjXzhZHeTKdT0E/YsiFQ=";
> +        aarch64-darwin = "sha256-Ivx6KCzAxy6DAffVirb90ZMSGTIS/UXQEhZQebFjV3s=";

```
error: hash mismatch in fixed-output derivation '/nix/store/9nkz0g7xcppsz1dfdhn4s2z35z9qz671-verible-0.0.3956-deps.tar.gz.drv':
           likely URL: (unknown)
            specified: sha256-Ivx6KCzAxy6DAffVirb90ZMSGTIS/UXQEhZQebFjV3s=
                  got: sha256-bkw4ErWYblzr3lQhoXSBqIBHjXzhZHeTKdT0E/YsiFQ=
        expected path: /nix/store/d30pzvj08p7hlhsb3q4fczhp790cmyn7-verible-0.0.3956-deps.tar.gz
             got path: /nix/store/0d8mncfgdyppca3vgchwkg0qj30lfx2i-verible-0.0.3956-deps.tar.gz
```

This is most likely a case-sensitivity issue – please don’t break the hash for users with case‐sensitive stores. It should be normalized in `postFetch` instead.
