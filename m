From: "alaestor" <alaestor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Errors with 'Failed to create VAAPI encoder'
Date: Thu, 11 Dec 2025 03:18:08 +0000
Message-ID: <469740.c3639887065@nixpkgs.nixlore.dev>
In-Reply-To: <469740@nixpkgs.nixlore.dev>
References: <469740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469740#issuecomment-3639887065
X-GitHub-Login: alaestor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using an AMD platform; 5800X3D / 7900 XTX. I only have...
```
  hardware.graphics = {
    enable        = true;
    enable32Bit   = true;
    extraPackages = with pkgs; [ rocmPackages.clr.icd ]; # unrelated
  };
# ...
  programs.alvr = {
    enable = true;
    openFirewall = true;
  };
```
Which worked fine prior to 25.11+ / alvr 20.14.1

  libva-utils vainfo
```
λ nix-shell -p libva-utils --run vainfo
this path will be fetched (0.49 MiB download, 3.45 MiB unpacked):
  /nix/store/ifjpa2m0z36w4r1cdcj7cs343bwic91j-libva-utils-2.22.0
copying path '/nix/store/ifjpa2m0z36w4r1cdcj7cs343bwic91j-libva-utils-2.22.0' from 'https://cache.nixos.org'...
Trying display: wayland
libva info: VA-API version 1.22.0
libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
libva info: Found init function __vaDriverInit_1_22
libva info: va_openDriver() returns 0
vainfo: VA-API version: 1.22 (libva 2.22.0)
vainfo: Driver version: Mesa Gallium driver 25.3.1 for AMD Radeon RX 7900 XTX (radeonsi, navi31, LLVM 21.1.2, DRM 3.64, 6.18.0)
vainfo: Supported profile and entrypoints
      VAProfileH264ConstrainedBaseline: VAEntrypointVLD
      VAProfileH264ConstrainedBaseline: VAEntrypointEncSlice
      VAProfileH264Main               : VAEntrypointVLD
      VAProfileH264Main               : VAEntrypointEncSlice
      VAProfileH264High               : VAEntrypointVLD
      VAProfileH264High               : VAEntrypointEncSlice
      VAProfileHEVCMain               : VAEntrypointVLD
      VAProfileHEVCMain               : VAEntrypointEncSlice
      VAProfileHEVCMain10             : VAEntrypointVLD
      VAProfileHEVCMain10             : VAEntrypointEncSlice
      VAProfileJPEGBaseline           : VAEntrypointVLD
      VAProfileVP9Profile0            : VAEntrypointVLD
      VAProfileVP9Profile2            : VAEntrypointVLD
      VAProfileAV1Profile0            : VAEntrypointVLD
      VAProfileAV1Profile0            : VAEntrypointEncSlice
      VAProfileNone                   : VAEntrypointVideoProc
```
