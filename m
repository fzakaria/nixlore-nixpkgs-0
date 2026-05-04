From: "mobergmann" <mobergmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.cartopy
Date: Mon, 04 May 2026 20:59:59 +0000
Message-ID: <516636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516636
X-GitHub-Login: mobergmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix develop` for this flake:
```nix
{
  inputs = { nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable"; };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [ python313Packages.cartopy ];
      };
    };
}
```
You can change `python313Packages.cartopy` to any of the list below and it wont build.
- [python314Packages.cartopy](https://search.nixos.org/packages?channel=unstable&query=cartopy)
- [python313Packages.cartopy](https://search.nixos.org/packages?channel=unstable&query=cartopy)
- [python312Packages.cartopy](https://search.nixos.org/packages?channel=25.11&query=cartopy&show=python312Packages.cartopy)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/327874596

### Relevant log output
```console
warning: Git tree '/home/mobergmann/Source/mobile-communication' is dirty
evaluating derivation 'git+file:///home/mobergmann/Source/mobile-communication#devShells.x86_64-linux.default'
error: Cannot build '/nix/store/pd9f8y4q0i5jxn97avgg7gn0wpcm0w7w-python3.14-cartopy-0.25.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4qwwrp9wjwvxc80lk04plpkxxd6yqfg0-python3.14-cartopy-0.25.0-dist
         /nix/store/l0py3xnlfx47l8nznjjr0lry5kicc59r-python3.14-cartopy-0.25.0
       Last 25 log lines:
       > FAILED tests/crs/test_transverse_mercator.py::TestTransverseMercator::test_osgb_vals[False] - AssertionError:
       > FAILED tests/crs/test_transverse_mercator.py::TestOSGB::test_default[True] - AssertionError:
       > FAILED tests/crs/test_transverse_mercator.py::TestOSGB::test_default[False] - AssertionError:
       > FAILED tests/crs/test_transverse_mercator.py::TestOSNI::test_default[True] - AssertionError:
       > FAILED tests/crs/test_transverse_mercator.py::TestOSNI::test_default[False] - AssertionError:
       > FAILED tests/mpl/test_axes.py::test_geoaxes_no_subslice - Failed: Error: Image files did not match.
       > FAILED tests/mpl/test_axes.py::test_geoaxes_set_boundary_clipping - Failed: Error: Image files did not match.
       > FAILED tests/mpl/test_contour.py::test_plot_after_contour_doesnt_shrink[contour] - AssertionError:
       > FAILED tests/mpl/test_gridliner.py::test_gridliner_labels_zoom - assert [<cartopy.mpl...b7080c0>, ...] == [<cartopy.mpl...b7080c0>, ...]
       > FAILED tests/mpl/test_images.py::test_imshow - Failed: Error: Image files did not match.
       > FAILED tests/mpl/test_images.py::test_stock_img - Failed: Error: Image files did not match.
       > FAILED tests/mpl/test_images.py::test_pil_Image - Failed: Error: Image files did not match.
       > FAILED tests/mpl/test_images.py::test_background_img - Failed: Error: Image files did not match.
       > FAILED tests/mpl/test_mpl_integration.py::test_cursor_values - AssertionError: assert b'-181.5, 50 ... 178.500000E)' == b'-181.5, 50 ... 1...
       > FAILED tests/mpl/test_pseudo_color.py::test_pcolormesh_datalim - AssertionError:
       > FAILED tests/mpl/test_set_extent.py::test_extents - AssertionError:
       > FAILED tests/mpl/test_set_extent.py::test_get_extent - AssertionError:
       > FAILED tests/mpl/test_ticker.py::test_LatitudeFormatter_mercator - AssertionError: assert ['79.8166°S',....7746°N', ...] == ['80°S', '60°..., ...
       > FAILED tests/test_crs_transform_vectors.py::TestTransformVectors::test_invalid_y_domain - AssertionError:
       > FAILED tests/test_crs_transform_vectors.py::TestTransformVectors::test_invalid_xy_domain_corner - AssertionError:
       > FAILED tests/test_polygon.py::TestMisc::test_infinite_loop_bounds[InterruptedGoodeHomolosine] - assert 3148724.315906706 == nan ± ???
       > FAILED tests/test_polygon.py::TestMisc::test_infinite_loop_bounds[Mollweide] - assert 0.0 == nan ± ???
       > FAILED tests/test_polygon.py::TestMisc::test_tiny_point_between_boundary_points - AssertionError: Got area 85832.84574015415, expecting ~81336
       > FAILED tests/test_vector_transform.py::Test_vector_scalar_to_grid::test_with_transform - AssertionError:
       > = 39 failed, 625 passed, 7 skipped, 219 deselected, 2 xfailed, 7 warnings in 14.41s =
       For full logs, run:
         nix log /nix/store/pd9f8y4q0i5jxn97avgg7gn0wpcm0w7w-python3.14-cartopy-0.25.0.drv
error: Cannot build '/nix/store/psaav1kgj32yc9pzcwg1clwiyz4vvzjg-nix-shell-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2wlg17z1xmbypm0fgs9sglgi1vhmjsar-nix-shell-env
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.85, NixOS, 25.11 (Xantusia), 25.11.20260501.26ef669`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"home-manager-24.05.tar.gz, home-manager-unstable, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/zg0fzjv0hmm0g6jdbqcf6b81b4hrqi5p-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516636
