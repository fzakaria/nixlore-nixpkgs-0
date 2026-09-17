From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deploy-rs: 0-unstable-2026-02-02 -> 0-unstable-2026-09-14
Date: Thu, 17 Sep 2026 14:17:28 +0000
Message-ID: <563931.rc4037874828@nixpkgs.nixlore.dev>
In-Reply-To: <563931.patch.711113a82673@nixpkgs.nixlore.dev>
References: <563931@nixpkgs.nixlore.dev> <563931.patch.711113a82673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563931#discussion_r4037874828
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deploy-rs/package.nix b/pkgs/by-name/de/deploy-rs/package.nix
> @@ -2,20 +2,23 @@
> [...]
> +    rev = "e760371d631165e7d8de5b0dcf148e21ec4c16f0";
> +    hash = "sha256-UXFQ7tFiwn8sPz0EV4CBB2PCf/ZiGIHWn/6MXk81Lxs=";
>    };
>  
> -  cargoHash = "sha256-9O93YTEz+e2oxenE0gwxsbz55clbKo9+37yVOqz7ErE=";
> +  cargoHash = "sha256-ONGMdmkKGPJ+6KF2hkZQBefkug/C5ZEqPidKR6OkCbU=";
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };

Rn tests on aarch64-darwin are failing. This sandbox allowance should do the trick

```suggestion
  cargoHash = "sha256-ONGMdmkKGPJ+6KF2hkZQBefkug/C5ZEqPidKR6OkCbU=";

  # Tests use the FSEvents API on macOS, which the darwin sandbox blocks by default
  sandboxProfile = ''
    (allow mach-lookup (global-name "com.apple.FSEvents"))
  '';

  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```
