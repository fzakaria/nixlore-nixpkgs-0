From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppe: fix build with cmake 4
Date: Fri, 24 Oct 2025 03:46:49 +0000
Message-ID: <455096.c3440820112@nixpkgs.nixlore.dev>
In-Reply-To: <455096@nixpkgs.nixlore.dev>
References: <455096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455096#issuecomment-3440820112
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455096`
Commit: [`b0c666abf5a102d30203683c87e8ebab9ce61c5b`](https://github.com/NixOS/nixpkgs/commit/b0c666abf5a102d30203683c87e8ebab9ce61c5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0c666abf5a102d30203683c87e8ebab9ce61c5b..pull/455096/head))
Merge: [`e80f0174ab220ade36dc08a2b9c51a7adc366852`](https://github.com/NixOS/nixpkgs/commit/e80f0174ab220ade36dc08a2b9c51a7adc366852)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18767158617

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.pyscf
- python312Packages.pyscf.dist
- python312Packages.simple-dftd3
- python312Packages.simple-dftd3.dist
- python313Packages.pyscf
- python313Packages.pyscf.dist
- python313Packages.simple-dftd3
- python313Packages.simple-dftd3.dist

  :white_check_mark: 5 packages built:

- cppe
- python312Packages.cppe
- python312Packages.cppe.dist
- python313Packages.cppe
- python313Packages.cppe.dist

---

Error logs: `x86_64-linux`

python312Packages.pyscf
<pre>  /build/source/pyscf/solvent/test/test_ddcosmo.py:304: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    ylm[l] = scipy.special.sph_harm(0, l, theta, varphi).real

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /build/source/pyscf/solvent/test/test_ddcosmo.py:306: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f1 = scipy.special.sph_harm(-m, l, theta, varphi)

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /build/source/pyscf/solvent/test/test_ddcosmo.py:307: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f2 = scipy.special.sph_harm( m, l, theta, varphi)

pyscf/tools/test/test_fcidump.py::KnownValues::test_to_scf_with_symmetry
  /build/source/pyscf/lib/misc.py:648: UserWarning: method set() only supports keyword arguments.
  Arguments &lt;pyscf.gto.mole.Mole object at 0x7fff9e0d99d0&gt; are ignored.
    warnings.warn(&#x27;method set() only supports keyword arguments.\n&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyscf/solvent/test/test_pol_embed.py::TestPolEmbed::test_pe_scf_ecp - RuntimeError: Failed to converge induced dipole moments.
= 1 failed, 2654 passed, 49 skipped, 350 deselected, 200563 warnings in 4113.44s (1:08:33) =</pre>

python313Packages.pyscf
<pre>  /build/source/pyscf/solvent/test/test_ddcosmo.py:304: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    ylm[l] = scipy.special.sph_harm(0, l, theta, varphi).real

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /build/source/pyscf/solvent/test/test_ddcosmo.py:306: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f1 = scipy.special.sph_harm(-m, l, theta, varphi)

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /build/source/pyscf/solvent/test/test_ddcosmo.py:307: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f2 = scipy.special.sph_harm( m, l, theta, varphi)

pyscf/tools/test/test_fcidump.py::KnownValues::test_to_scf_with_symmetry
  /build/source/pyscf/lib/misc.py:648: UserWarning: method set() only supports keyword arguments.
  Arguments &lt;pyscf.gto.mole.Mole object at 0x7fffc0938190&gt; are ignored.
    warnings.warn(&#x27;method set() only supports keyword arguments.\n&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyscf/solvent/test/test_pol_embed.py::TestPolEmbed::test_pe_scf_ecp - RuntimeError: Failed to converge induced dipole moments.
= 1 failed, 2654 passed, 49 skipped, 350 deselected, 200563 warnings in 4109.14s (1:08:29) =</pre>

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- cppe
- python312Packages.cppe
- python312Packages.cppe.dist
- python313Packages.cppe
- python313Packages.cppe.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pyscf
- python312Packages.pyscf.dist
- python313Packages.pyscf
- python313Packages.pyscf.dist

  :white_check_mark: 5 packages built:

- cppe
- python312Packages.cppe
- python312Packages.cppe.dist
- python313Packages.cppe
- python313Packages.cppe.dist

---

Error logs: `x86_64-darwin`

python312Packages.pyscf
<pre>
pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /nix/build/nix-10920-1391378648/source/pyscf/solvent/test/test_ddcosmo.py:306: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f1 = scipy.special.sph_harm(-m, l, theta, varphi)

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /nix/build/nix-10920-1391378648/source/pyscf/solvent/test/test_ddcosmo.py:307: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f2 = scipy.special.sph_harm( m, l, theta, varphi)

pyscf/tools/test/test_fcidump.py::KnownValues::test_to_scf_with_symmetry
  /nix/build/nix-10920-1391378648/source/pyscf/lib/misc.py:648: UserWarning: method set() only supports keyword arguments.
  Arguments &lt;pyscf.gto.mole.Mole object at 0x15a1ec950&gt; are ignored.
    warnings.warn(&#x27;method set() only supports keyword arguments.\n&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyscf/df/test/test_df_hessian.py::KnownValues::test_uks_hess - AssertionError: np.float64(0.0005703997261376492) != 0 within 4 places (np....
FAILED pyscf/mcscf/test/test_umc1step.py::KnownValues::test_ucasscf - AssertionError: np.float64(-75.73025017306321) != -75.7460662487894 within ...
FAILED pyscf/solvent/test/test_pol_embed.py::TestPolEmbed::test_pe_scf_ecp - RuntimeError: Failed to converge induced dipole moments.
= 3 failed, 2652 passed, 49 skipped, 350 deselected, 199921 warnings in 5401.46s (1:30:01) =</pre>

python313Packages.pyscf
<pre>    ylm[l] = scipy.special.sph_harm(0, l, theta, varphi).real

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /nix/build/nix-10920-1391378647/source/pyscf/solvent/test/test_ddcosmo.py:306: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f1 = scipy.special.sph_harm(-m, l, theta, varphi)

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /nix/build/nix-10920-1391378647/source/pyscf/solvent/test/test_ddcosmo.py:307: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f2 = scipy.special.sph_harm( m, l, theta, varphi)

pyscf/tools/test/test_fcidump.py::KnownValues::test_to_scf_with_symmetry
  /nix/build/nix-10920-1391378647/source/pyscf/lib/misc.py:648: UserWarning: method set() only supports keyword arguments.
  Arguments &lt;pyscf.gto.mole.Mole object at 0x158a802d0&gt; are ignored.
    warnings.warn(&#x27;method set() only supports keyword arguments.\n&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyscf/mcscf/test/test_umc1step.py::KnownValues::test_ucasscf - AssertionError: np.float64(-75.73025017306321) != -75.7460662487894 within ...
FAILED pyscf/solvent/test/test_pol_embed.py::TestPolEmbed::test_pe_scf_ecp - RuntimeError: Failed to converge induced dipole moments.
= 2 failed, 2653 passed, 49 skipped, 350 deselected, 199921 warnings in 5411.05s (1:30:11) =</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pyscf
- python312Packages.pyscf.dist
- python313Packages.pyscf
- python313Packages.pyscf.dist

  :white_check_mark: 5 packages built:

- cppe
- python312Packages.cppe
- python312Packages.cppe.dist
- python313Packages.cppe
- python313Packages.cppe.dist

---

Error logs: `aarch64-darwin`

python312Packages.pyscf
<pre>  /nix/build/nix-7985-3709674225/source/pyscf/solvent/test/test_ddcosmo.py:304: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    ylm[l] = scipy.special.sph_harm(0, l, theta, varphi).real

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /nix/build/nix-7985-3709674225/source/pyscf/solvent/test/test_ddcosmo.py:306: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f1 = scipy.special.sph_harm(-m, l, theta, varphi)

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /nix/build/nix-7985-3709674225/source/pyscf/solvent/test/test_ddcosmo.py:307: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f2 = scipy.special.sph_harm( m, l, theta, varphi)

pyscf/tools/test/test_fcidump.py::KnownValues::test_to_scf_with_symmetry
  /nix/build/nix-7985-3709674225/source/pyscf/lib/misc.py:648: UserWarning: method set() only supports keyword arguments.
  Arguments &lt;pyscf.gto.mole.Mole object at 0x122922c00&gt; are ignored.
    warnings.warn(&#x27;method set() only supports keyword arguments.\n&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyscf/solvent/test/test_pol_embed.py::TestPolEmbed::test_pe_scf_ecp - RuntimeError: Failed to converge induced dipole moments.
= 1 failed, 2654 passed, 49 skipped, 350 deselected, 200613 warnings in 3683.49s (1:01:23) =</pre>

python313Packages.pyscf
<pre>  /nix/build/nix-7985-3709674226/source/pyscf/solvent/test/test_ddcosmo.py:304: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    ylm[l] = scipy.special.sph_harm(0, l, theta, varphi).real

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /nix/build/nix-7985-3709674226/source/pyscf/solvent/test/test_ddcosmo.py:306: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f1 = scipy.special.sph_harm(-m, l, theta, varphi)

pyscf/solvent/test/test_ddcosmo.py: 2100 warnings
  /nix/build/nix-7985-3709674226/source/pyscf/solvent/test/test_ddcosmo.py:307: DeprecationWarning: `scipy.special.sph_harm` is deprecated as of SciPy 1.15.0 and will be removed in SciPy 1.17.0. Please use `scipy.special.sph_harm_y` instead.
    f2 = scipy.special.sph_harm( m, l, theta, varphi)

pyscf/tools/test/test_fcidump.py::KnownValues::test_to_scf_with_symmetry
  /nix/build/nix-7985-3709674226/source/pyscf/lib/misc.py:648: UserWarning: method set() only supports keyword arguments.
  Arguments &lt;pyscf.gto.mole.Mole object at 0x11636c410&gt; are ignored.
    warnings.warn(&#x27;method set() only supports keyword arguments.\n&#x27;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pyscf/solvent/test/test_pol_embed.py::TestPolEmbed::test_pe_scf_ecp - RuntimeError: Failed to converge induced dipole moments.
= 1 failed, 2654 passed, 49 skipped, 350 deselected, 200613 warnings in 3678.92s (1:01:18) =</pre>
