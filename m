From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/smartd: harden, add nixos tests
Date: Tue, 29 Sep 2026 22:09:52 +0000
Message-ID: <550343.rc4138852319@nixpkgs.nixlore.dev>
In-Reply-To: <550343.patch.b0108a7cbd42@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev> <550343.patch.b0108a7cbd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343#discussion_r4138852319
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/smartd.nix b/nixos/tests/smartd.nix
> @@ -0,0 +1,215 @@
> [...]
> +      '';
> +    }
> +  );
> +
> +  manuallyMonitored = runTest (
> +    { lib, ... }:
> +    {
> +      name = "smartd-autodetect";

Nit: manuallyMonitored reuses name = "smartd-autodetect", so both tests build as vm-test-run-smartd-autodetect and can't be told apart in a combined build log.
```suggestion
      name = "smartd-manually-monitored";
```
