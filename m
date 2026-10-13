From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optiland: 0.6.2 -> 0.6.3
Date: Tue, 13 Oct 2026 00:33:36 +0000
Message-ID: <572833.c6135335498@nixpkgs.nixlore.dev>
In-Reply-To: <572833@nixpkgs.nixlore.dev>
References: <572833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572833#issuecomment-6135335498
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572833`
Commit: `d328e43b804a6dbf69f9c71ab44298cb4cf170e9`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- python314Packages.optiland
- optiland
- python313Packages.optiland

---

python314Packages.optiland
<pre>  /build/source/tests/test_fileio/test_oslo_roundtrip.py:39: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.7.0; use optic.surfaces.add() instead.
    optic.add_surface(index=0, radius=be.inf, thickness=100)

tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /build/source/tests/test_fileio/test_oslo_roundtrip.py:40: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.7.0; use optic.surfaces.add() instead.
    optic.add_surface(

tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /build/source/tests/test_fileio/test_oslo_roundtrip.py:43: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.7.0; use optic.surfaces.add() instead.
    optic.add_surface(index=2, radius=-10.0, thickness=20.0)

tests/test_fileio/test_oslo_roundtrip.py::test_oslo_roundtrip_nao
  /build/source/tests/test_fileio/test_oslo_roundtrip.py:44: DeprecationWarning: Optic.add_surface is deprecated and will be removed in v0.7.0; use optic.surfaces.add() instead.
    optic.add_surface(index=3)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_materials.py::TestBaseMaterial::test_large_array_cache_key_avoids_python_scalar_overhead[backend=numpy] - AssertionError: Large-array content checks incur excessive per-element over...
FAILED tests/test_materials.py::TestBaseMaterial::test_large_array_cache_key_avoids_python_scalar_overhead[backend=torch] - AssertionError: Large-array content checks incur excessive per-element over...
= 2 failed, 11862 passed, 251 skipped, 2 xfailed, 2000 warnings in 975.90s (0:16:15) =</pre>

python313Packages.optiland
<pre>  /build/source/optiland/surfaces/standard_surface.py:70: RuntimeWarning: Newton-Raphson intersection rejected 1973 of 2001 ray(s) from implicit differentiation after 100 iteration(s): 1973 with non-finite state at the root. Rejected rays keep their detached primal forward value and contribute zero gradient.
    return geometry.distance(rays, aperture=surface.aperture)

tests/test_ray_aiming_finite_wide_angle.py: 158 warnings
  /build/source/optiland/surfaces/standard_surface.py:70: RuntimeWarning: Newton-Raphson intersection rejected 1 of 21 ray(s) from implicit differentiation after 100 iteration(s): 1 with non-finite state at the root. Rejected rays keep their detached primal forward value and contribute zero gradient.
    return geometry.distance(rays, aperture=surface.aperture)

tests/test_analysis.py::TestIncoherentIrradiance::test_irradiance_autodiff[backend=torch]
tests/test_analysis.py::TestRadiantIntensity::test_intensity_autodiff[backend=torch]
  /build/source/optiland/materials/material.py:109: OptilandMaterialWarning: Material &#x27;bk7&#x27; matches exactly in multiple catalogs [&#x27;cdgm&#x27;, &#x27;hikari&#x27;, &#x27;hoya&#x27;, &#x27;lzos&#x27;, &#x27;ohara&#x27;, &#x27;schott&#x27;, &#x27;sumita&#x27;]; resolved to catalog &#x27;schott&#x27;. Pass catalog=&lt;name&gt; to disambiguate and silence this warning.
    file, self.material_data = self._retrieve_file()

tests/test_huygens_psf.py::TestHuygensPSF::test_view_invalid_projection
  /build/source/tests/test_huygens_psf.py:471: UserWarning: The PSF view has a high oversampling factor (4.13). Results may be inaccurate.
    psf_instance.view(projection=&quot;invalid_projection_type&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_materials.py::TestBaseMaterial::test_large_array_cache_key_avoids_python_scalar_overhead[backend=torch] - AssertionError: Large-array content checks incur excessive per-element over...
= 1 failed, 11863 passed, 251 skipped, 2 xfailed, 1998 warnings in 959.82s (0:15:59) =</pre>
