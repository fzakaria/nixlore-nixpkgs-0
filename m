From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffle: init at 0.5.5
Date: Wed, 30 Sep 2026 08:58:36 +0000
Message-ID: <563908.rc4142767564@nixpkgs.nixlore.dev>
In-Reply-To: <563908.patch.d22a173d49eb@nixpkgs.nixlore.dev>
References: <563908@nixpkgs.nixlore.dev> <563908.patch.d22a173d49eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563908#discussion_r4142767564
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffle/package.nix b/pkgs/by-name/di/diffle/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    runHook preCheck
> +    npm test
> +    runHook postCheck
> +  '';
> +
> +  postCheck = ''
> +    # vitest caches run results under node_modules, which the install hook then
> +    # copies into $out; removing it keeps the output deterministic.

Nit: move the comment out here helps prevent rebuild when the comment changes.

```suggestion
    # vitest caches run results under node_modules, which the install hook then
    # copies into $out; removing it keeps the output deterministic.
    postCheck = ''    
```
