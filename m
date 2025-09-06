From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Sat, 06 Sep 2025 17:21:08 +0000
Message-ID: <438765.c3262676585@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3262676585
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added 


```nix
boot.kernelPatches = [
  # Fix the /proc/net/tcp seek issue
  # Impacts tailscale: https://github.com/tailscale/tailscale/issues/16966
  {
    name = "proc: fix missing pde_set_flags() for net proc files";
    patch = pkgs.fetchurl {
      name = "fix-missing-pde_set_flags-for-net-proc-files.patch";
      url = "https://patchwork.kernel.org/project/linux-fsdevel/patch/20250821105806.1453833-1-wangzijie1@honor.com/raw/";
      hash = "sha256-DbQ8FiRj65B28zP0xxg6LvW5ocEH8AHOqaRbYZOTDXg=";
    };
  }
];

```

to my `configuration.nix` and I'm still getting the tailscale test failures:

```
tailscale> --- FAIL: TestGetList (0.00s)
tailscale>     portlist_test.go:19: seek /proc/net/tcp: illegal seek
tailscale> --- FAIL: TestIgnoreLocallyBoundPorts (0.00s)
tailscale>     portlist_test.go:40: seek /proc/net/tcp: illegal seek
tailscale> --- FAIL: TestPoller (0.00s)
tailscale>     portlist_test.go:61: seek /proc/net/tcp: illegal seek
tailscale> FAIL
tailscale> FAIL tailscale.com/portlist  0.011s
tailscale> FAIL
error: builder for '/nix/store/18r5bq5bx8n79mgpv69mnfjq8w7z05b0-tailscale-1.82.5.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/2d30r0rb6ljm12j1nxvggj9dgran1ld2-system-generators.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vx6hldgjp4d8h00wdr8y9z45gr2bzlyg-system-path.drv' failed to build
error (ignored): error: cannot unlink "/tmp/nix-build-linux-6.16.4.drv-3/build": Directory not empty
error: 1 dependencies of derivation '/nix/store/kgmzzcslgqvg21z77bnrdngl9780krix-nixos-system-nixos-25.05.20250904.fe83bbd.drv' failed to build
```

Is there something else I'm missing? My config is [here](https://github.com/vaibhavsagar/nixos-config/blob/fdcd1cbb48ee20f3e1796503bc1a14897b663fba/fractal-terra/configuration.nix).
