From: "simplexforce" <simplexforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-media-driver: `Bus error (core dumped)` on Intel Arc B580 (Battlemage)
Date: Tue, 14 Apr 2026 07:58:15 +0000
Message-ID: <506234.c4242185776@nixpkgs.nixlore.dev>
In-Reply-To: <506234@nixpkgs.nixlore.dev>
References: <506234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506234#issuecomment-4242185776
X-GitHub-Login: simplexforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building the latest tag of intel-media-driver (26.1.6) myself, and also updated both libva and libva-utils to version 2.23.0, but I still got the following result:
```
$ vainfo

Trying display: wayland
libva info: VA-API version 1.23.0
libva info: User environment variable requested driver 'iHD'
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_23
Bus error                  (core dumped) vainfo
```

The final fix turned out to be this PR:  
https://github.com/intel/media-driver/pull/1990

In my local nixpkgs repo, I made the following change in `pkgs/by-name/in/intel-media-driver/package.nix#L27`:

```nix
  src = fetchFromGitHub {
    # owner = "intel";
    owner = "KevinKickass";
    repo = "media-driver";
    # tag = "intel-media-${finalAttrs.version}";
    # hash = "sha256-Vy489YYuaI+atWiNiVyN/JXIMhSCWC5murJcn/qVb74=";
    rev = "6fd403729d0e591eae99e27d9891692f318eaba8";
    sha256 = "sha256-hBjNjNYuKciHymzk/O+qnN9yKJa1PDCLTCiOthndak0=";
  };
```

Then I rebuilt intel-media-driver based on that change, and the problem was solved. Note that I was still using mesa, libva, and libva-utils from the `nixos-unstable` channel. The versions of libva and libva-utils were still 2.23.0. When I ran `vainfo`, I got:
```
Trying display: wayland
libva info: VA-API version 1.23.0
libva info: User environment variable requested driver 'iHD'
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_23
libva info: va_openDriver() returns 0
vainfo: VA-API version: 1.23 (libva 2.23.0)
vainfo: Driver version: Intel iHD driver for Intel(R) Gen Graphics - 26.1.3 ()
vainfo: Supported profile and entrypoints
      VAProfileNone                   :	VAEntrypointVideoProc
      VAProfileMPEG2Simple            :	VAEntrypointVLD
      VAProfileMPEG2Main              :	VAEntrypointVLD
      VAProfileH264Main               :	VAEntrypointVLD
      VAProfileH264Main               :	VAEntrypointEncSlice
      VAProfileH264High               :	VAEntrypointVLD
      VAProfileH264High               :	VAEntrypointEncSlice
      VAProfileJPEGBaseline           :	VAEntrypointVLD
      VAProfileJPEGBaseline           :	VAEntrypointEncPicture
      VAProfileH264ConstrainedBaseline:	VAEntrypointVLD
      VAProfileH264ConstrainedBaseline:	VAEntrypointEncSlice
      VAProfileVP8Version0_3          :	VAEntrypointVLD
      VAProfileHEVCMain               :	VAEntrypointVLD
      VAProfileHEVCMain               :	VAEntrypointEncSlice
      VAProfileHEVCMain10             :	VAEntrypointVLD
      VAProfileHEVCMain10             :	VAEntrypointEncSlice
      VAProfileVP9Profile0            :	VAEntrypointVLD
      VAProfileVP9Profile1            :	VAEntrypointVLD
      VAProfileVP9Profile2            :	VAEntrypointVLD
      VAProfileVP9Profile3            :	VAEntrypointVLD
      VAProfileHEVCMain12             :	VAEntrypointVLD
      VAProfileHEVCMain422_10         :	VAEntrypointVLD
      VAProfileHEVCMain422_10         :	VAEntrypointEncSlice
      VAProfileHEVCMain422_12         :	VAEntrypointVLD
      VAProfileHEVCMain444            :	VAEntrypointVLD
      VAProfileHEVCMain444            :	VAEntrypointEncSlice
      VAProfileHEVCMain444_10         :	VAEntrypointVLD
      VAProfileHEVCMain444_10         :	VAEntrypointEncSlice
      VAProfileHEVCMain444_12         :	VAEntrypointVLD
      VAProfileHEVCSccMain            :	VAEntrypointVLD
      VAProfileHEVCSccMain            :	VAEntrypointEncSlice
      VAProfileHEVCSccMain10          :	VAEntrypointVLD
      VAProfileHEVCSccMain10          :	VAEntrypointEncSlice
      VAProfileHEVCSccMain444         :	VAEntrypointVLD
      VAProfileHEVCSccMain444         :	VAEntrypointEncSlice
      VAProfileAV1Profile0            :	VAEntrypointVLD
      VAProfileAV1Profile0            :	VAEntrypointEncSlice
      VAProfileHEVCSccMain444_10      :	VAEntrypointVLD
      VAProfileHEVCSccMain444_10      :	VAEntrypointEncSlice
```

Then I briefly tested a few applications that used to crash during VA-API initialization, and now they all work properly.

On the nixpkgs side, there’s basically nothing special that needs to be changed. We just need to wait for https://github.com/intel/media-driver/pull/1990 to be merged into the main branch of intel-media-driver, and then update the intel-media-driver version in nixpkgs accordingly. I think we should close the issue only after all of this is done, for now, let's keep it open to track the problem.
