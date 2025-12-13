From: "actuday6418" <actuday6418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu regression causing freezes, fix available upstream
Date: Sat, 13 Dec 2025 05:42:53 +0000
Message-ID: <466945.c3648971068@nixpkgs.nixlore.dev>
In-Reply-To: <466945@nixpkgs.nixlore.dev>
References: <466945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466945#issuecomment-3648971068
X-GitHub-Login: actuday6418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `Ryzen 5 7600` with no discrete GPU, @Michael-D-Hart 's fix 
```
To update to the latest 25.11 and not pin my flake to that commit I have an override:

configuration.nix

{ pkgs, ... }:{
 ....
  hardware.firmware = [
    (pkgs.linux-firmware.overrideAttrs (old: {
      version = "20251111";
      src = pkgs.fetchurl {
        # https://www.kernel.org/pub/linux/kernel/firmware/
        url = "https://www.kernel.org/pub/linux/kernel/firmware/linux-firmware-20251111.tar.gz";
        # > nix-prefetch-url https://www.kernel.org/pub/linux/kernel/firmware/linux-firmware-20251111.tar.gz
        sha256 = "0rp2ah8drcnl7fh9vbawa8p8c9lhvn1d8zkl48ckj20vba0maz2g";
      };
    }))
  ];
...
}

```
fixes it for me, but I still have rare stutters that last maybe 500ms each time, accompanied by `kernel: [drm] Fence fallback timer expired on ring gfx_0.1.0` in journalctl.
