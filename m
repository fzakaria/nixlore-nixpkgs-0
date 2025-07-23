From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.symfc: 1.3.3 -> 1.5.4
Date: Wed, 23 Jul 2025 12:15:12 +0000
Message-ID: <427707.c3107701906@nixpkgs.nixlore.dev>
In-Reply-To: <427707@nixpkgs.nixlore.dev>
References: <427707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427707#issuecomment-3107701906
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427707`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16469597998

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.sumo
- python312Packages.sumo.dist

  :white_check_mark: 12 packages built:

- python312Packages.atomman
- python312Packages.atomman.dist
- python312Packages.phonopy
- python312Packages.phonopy.dist
- python312Packages.symfc
- python312Packages.symfc.dist
- python313Packages.atomman
- python313Packages.atomman.dist
- python313Packages.phonopy
- python313Packages.phonopy.dist
- python313Packages.symfc
- python313Packages.symfc.dist

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- python312Packages.atomman
- python312Packages.atomman.dist
- python312Packages.phonopy
- python312Packages.phonopy.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.symfc
- python312Packages.symfc.dist
- python313Packages.atomman
- python313Packages.atomman.dist
- python313Packages.phonopy
- python313Packages.phonopy.dist
- python313Packages.symfc
- python313Packages.symfc.dist

---

Error logs: `aarch64-linux`

python312Packages.symfc
<pre>        assert np.linalg.norm(eigvecs[:, 1]) == pytest.approx(1.0)
        assert np.linalg.norm(eigvecs[:, 2]) == pytest.approx(1.0)
        assert eigvecs[:, 0] @ eigvecs[:, 1] == pytest.approx(0.0)
        assert eigvecs[:, 1] @ eigvecs[:, 2] == pytest.approx(0.0)
        assert eigvecs[:, 2] @ eigvecs[:, 0] == pytest.approx(0.0)

        for i in range(3):
            nonzero = np.where(np.abs(eigvecs[:, i]) > 1e-12)[0]
>           assert np.all(np.isclose(eigvecs[:, i][nonzero], eigvecs[nonzero[0], i]))
E           assert np.False_
E            +  where np.False_ = <function all at 0xfffff5e48b30>(array([ True, False,  True, False,  True, False,  True, False]))
E            +    where <function all at 0xfffff5e48b30> = np.all
E            +    and   array([ True, False,  True, False,  True, False,  True, False]) = <function isclose at 0xfffff5e96eb0>(array([-0.41032213,  0.2857197 , -0.41032213,  0.2857197 , -0.41032213,\n        0.2857197 , -0.41032213,  0.2857197 ]), np.float64(-0.41032213012035834))
E            +      where <function isclose at 0xfffff5e96eb0> = np.isclose

tests/utils/test_eig_tools.py:77: AssertionError
=========================== short test summary info ============================
FAILED tests/test_api_linalg.py::test_eigsh_and_eigh - assert np.False_
FAILED tests/utils/test_eig_tools.py::test_eigh_projector - assert np.False_
======================== 2 failed, 70 passed in 43.05s =========================</pre>

python313Packages.symfc
<pre>        assert np.linalg.norm(eigvecs[:, 1]) == pytest.approx(1.0)
        assert np.linalg.norm(eigvecs[:, 2]) == pytest.approx(1.0)
        assert eigvecs[:, 0] @ eigvecs[:, 1] == pytest.approx(0.0)
        assert eigvecs[:, 1] @ eigvecs[:, 2] == pytest.approx(0.0)
        assert eigvecs[:, 2] @ eigvecs[:, 0] == pytest.approx(0.0)

        for i in range(3):
            nonzero = np.where(np.abs(eigvecs[:, i]) > 1e-12)[0]
>           assert np.all(np.isclose(eigvecs[:, i][nonzero], eigvecs[nonzero[0], i]))
E           assert np.False_
E            +  where np.False_ = <function all at 0xfffff61f55b0>(array([ True, False,  True, False,  True, False,  True, False]))
E            +    where <function all at 0xfffff61f55b0> = np.all
E            +    and   array([ True, False,  True, False,  True, False,  True, False]) = <function isclose at 0xffffebf3faf0>(array([-0.41032213,  0.2857197 , -0.41032213,  0.2857197 , -0.41032213,\n        0.2857197 , -0.41032213,  0.2857197 ]), np.float64(-0.41032213012035834))
E            +      where <function isclose at 0xffffebf3faf0> = np.isclose

tests/utils/test_eig_tools.py:77: AssertionError
=========================== short test summary info ============================
FAILED tests/test_api_linalg.py::test_eigsh_and_eigh - assert np.False_
FAILED tests/utils/test_eig_tools.py::test_eigh_projector - assert np.False_
======================== 2 failed, 70 passed in 42.96s =========================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- python312Packages.atomman
- python312Packages.atomman.dist
- python312Packages.phonopy
- python312Packages.phonopy.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.symfc
- python312Packages.symfc.dist
- python313Packages.atomman
- python313Packages.atomman.dist
- python313Packages.phonopy
- python313Packages.phonopy.dist
- python313Packages.symfc
- python313Packages.symfc.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- python312Packages.atomman
- python312Packages.atomman.dist
- python312Packages.phonopy
- python312Packages.phonopy.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.symfc
- python312Packages.symfc.dist
- python313Packages.atomman
- python313Packages.atomman.dist
- python313Packages.phonopy
- python313Packages.phonopy.dist
- python313Packages.symfc
- python313Packages.symfc.dist
