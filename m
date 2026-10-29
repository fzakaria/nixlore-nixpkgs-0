From: "oryktos" <oryktos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.imageio: Not working on x86-64
Date: Thu, 29 Oct 2026 01:08:56 +0000
Message-ID: <580269.c6485042475@nixpkgs.nixlore.dev>
In-Reply-To: <580269@nixpkgs.nixlore.dev>
References: <580269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580269#issuecomment-6485042475
X-GitHub-Login: oryktos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get something similar with Nix-Darwin, NixOS/nixpkgs 26.05, Python 3.14; aarch64/Apple Silicon M4, MacOS Sequoia 15.7.7.

| input      | hash                                     |
| :--------- | :--------------------------------------- |
| Nixpkgs    | 08d3a97586f6b6343b3b5e799980773629432610 |
| Nix-Darwin | d31953cf55f9027a56e9be938daf5db8c5655663 |

darwin-rebuild output
```
building the system configuration...
warning: updating lock file "/private/etc/nix-darwin/flake.lock":
• Added input 'nix-darwin':
    'https://github.com/nix-darwin/nix-darwin/archive/d31953cf55f9027a56e9be938daf5db8c5655663.tar.gz?narHash=sha256-53jIZEWNh96irEXhsMZFoNhLJgGSU3nYl1i4wFQHAsU%3D' (2026-10-24)
• Added input 'nix-darwin/nixpkgs':
    follows 'nixpkgs'
• Added input 'nixpkgs':
    'https://github.com/NixOS/nixpkgs/archive/08d3a97586f6b6343b3b5e799980773629432610.tar.gz?narHash=sha256-56mFMf8heLNfYhcgbrh4GpN5x%2BG9JOfTFXZC3n6w0qM%3D' (2026-10-28)
error: Cannot build '/nix/store/135q3v2wnklrg0lh3wc7i7y40ba8az2i-python3.14-imageio-2.37.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/03mazsk9q1q9iiz0jrmaray8x4pnm5vg-python3.14-imageio-2.37.2-dist
         /nix/store/6im4rlrk5ym18raag481x760jpv49628-python3.14-imageio-2.37.2
       Last 25 log lines:
       > tests/test_tifffile.py::test_tifffile_reading_writing
       >   /nix/var/nix/builds/nix-24526-494192384/source/tests/test_tifffile.py:86: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
       >     assert (vol[i] == im2).all()
       >
       > tests/test_tifffile.py::test_tifffile_reading_writing
       >   /nix/var/nix/builds/nix-24526-494192384/source/tests/test_tifffile.py:105: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
       >     assert (ims[0] == im2).all()
       >
       > tests/test_tifffile.py::test_tifffile_reading_writing
       >   /nix/var/nix/builds/nix-24526-494192384/source/tests/test_tifffile.py:122: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
       >     assert (im1 == im3).all()
       >
       > tests/test_tifffile.py::test_tifffile_reading_writing
       >   /nix/var/nix/builds/nix-24526-494192384/source/tests/test_tifffile.py:131: DeprecationWarning: __array_wrap__ must accept context and return_scalar arguments (positionally) in the future. (Deprecated NumPy 2.0)
       >     assert (im1 == im3).all()
       >
       > tests/test_tifffile_v3.py::test_planarconfig
       >   /nix/var/nix/builds/nix-24526-494192384/source/imageio/plugins/tifffile_v3.py:224: DeprecationWarning: <tifffile.TiffWriter.write> data with shape (3, 10, 10) and dtype 'uint8' are stored as RGB with separate component planes. Future versions will store such data as MINISBLACK in separate pages by default, unless the 'photometric' and 'planarconfig' parameters are specified.
       >     self._fh.write(image, **kwargs)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_pillow.py::test_png_16bit - ValueError: Invalid mode for data type
       > FAILED tests/test_pillow_legacy.py::test_png - ValueError: Invalid mode for data type
       > = 2 failed, 280 passed, 5 skipped, 17 deselected, 6 xfailed, 350 warnings in 115.00s (0:01:54) =
       For full logs, run:
         nix log /nix/store/135q3v2wnklrg0lh3wc7i7y40ba8az2i-python3.14-imageio-2.37.2.drv
error: Cannot build '/nix/store/26s94b8gbbib1jkxzp7va7vixzqq8sj3-python3-3.14.8-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fjmbxh0x83qyyh5bndgfh693wc0binf1-python3-3.14.8-env
error: Cannot build '/nix/store/f3kr4956x8snfmdgghkyfgcnaix288b1-system-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zvc2xghzqp57qwsx4pfrarifv27n13lv-system-applications
error: Cannot build '/nix/store/qpzg3w55gzzisy1x773gavy4crw03lvx-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/waq5qkfm8kr0shcr0zv1lhr7fvvv6gfa-system-path
error: Cannot build '/nix/store/jrv9lxn3spxbck2hv7aa50d7449jxl8l-darwin-system-26.05.dirty.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/grd5ici75kbqlb57a9pyy0zziz5gwkvd-darwin-system-26.05.dirty
```
