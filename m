From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.symfc: 1.6.1 -> 1.7.0
Date: Thu, 07 May 2026 08:47:17 +0000
Message-ID: <517525.c4395585595@nixpkgs.nixlore.dev>
In-Reply-To: <517525@nixpkgs.nixlore.dev>
References: <517525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517525#issuecomment-4395585595
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517525`
Commit: [`742fcd39e9b0ca4dafa319dcb63e241f50e2ace4`](https://github.com/NixOS/nixpkgs/commit/742fcd39e9b0ca4dafa319dcb63e241f50e2ace4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/742fcd39e9b0ca4dafa319dcb63e241f50e2ace4..pull/517525/head))
Merge: [`28e11f28c34272732735c9fd82bb5540641df827`](https://github.com/NixOS/nixpkgs/commit/28e11f28c34272732735c9fd82bb5540641df827)

Logs: https://github.com/CHN-beta/nixpkgs-review-gha/actions/runs/25484939984

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- python313Packages.atomman
- python313Packages.atomman.dist
- python313Packages.phonopy
- python313Packages.phonopy.dist
- python313Packages.symfc
- python313Packages.symfc.dist
- python314Packages.phonopy
- python314Packages.phonopy.dist
- python314Packages.symfc
- python314Packages.symfc.dist

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- python313Packages.atomman
- python313Packages.atomman.dist
- python313Packages.phonopy
- python313Packages.phonopy.dist
- python313Packages.symfc
- python313Packages.symfc.dist
- python314Packages.phonopy
- python314Packages.phonopy.dist
- python314Packages.symfc
- python314Packages.symfc.dist

---

Error logs: `aarch64-linux`

python313Packages.symfc
<pre>        assert np.linalg.norm(eigvecs[:, 2]) == pytest.approx(1.0)
        assert eigvecs[:, 0] @ eigvecs[:, 1] == pytest.approx(0.0)
        assert eigvecs[:, 1] @ eigvecs[:, 2] == pytest.approx(0.0)
        assert eigvecs[:, 2] @ eigvecs[:, 0] == pytest.approx(0.0)

        for i in range(3):
            nonzero = np.where(np.abs(eigvecs[:, i]) &gt; 1e-12)[0]
&gt;           assert np.all(np.isclose(eigvecs[:, i][nonzero], eigvecs[nonzero[0], i]))
E           assert np.False_
E            +  where np.False_ = &lt;function all at 0xfffff5e44730&gt;(array([ True, False,  True, False,  True, False,  True, False]))
E            +    where &lt;function all at 0xfffff5e44730&gt; = np.all
E            +    and   array([ True, False,  True, False,  True, False,  True, False]) = &lt;function isclose at 0xfffff5e55230&gt;(array([-0.41032213,  0.2857197 , -0.41032213,  0.2857197 , -0.41032213,\n        0.2857197 , -0.41032213,  0.2857197 ]), np.float64(-0.41032213012035834))
E            +      where &lt;function isclose at 0xfffff5e55230&gt; = np.isclose

tests/utils/test_eig_tools_core.py:39: AssertionError
=========================== short test summary info ============================
FAILED tests/test_api_linalg.py::test_eigsh_and_eigh - assert np.False_
FAILED tests/utils/test_eig_tools.py::test_eigh_projector - assert np.False_
FAILED tests/utils/test_eig_tools_core.py::test_eigh_projector - assert np.False_
======================== 3 failed, 93 passed in 22.47s =========================</pre>

python314Packages.symfc
<pre>        assert np.linalg.norm(eigvecs[:, 2]) == pytest.approx(1.0)
        assert eigvecs[:, 0] @ eigvecs[:, 1] == pytest.approx(0.0)
        assert eigvecs[:, 1] @ eigvecs[:, 2] == pytest.approx(0.0)
        assert eigvecs[:, 2] @ eigvecs[:, 0] == pytest.approx(0.0)

        for i in range(3):
            nonzero = np.where(np.abs(eigvecs[:, i]) &gt; 1e-12)[0]
&gt;           assert np.all(np.isclose(eigvecs[:, i][nonzero], eigvecs[nonzero[0], i]))
E           assert np.False_
E            +  where np.False_ = &lt;function all at 0xfffff5b1d5f0&gt;(array([ True, False,  True, False,  True, False,  True, False]))
E            +    where &lt;function all at 0xfffff5b1d5f0&gt; = np.all
E            +    and   array([ True, False,  True, False,  True, False,  True, False]) = &lt;function isclose at 0xfffff5b2d870&gt;(array([-0.41032213,  0.2857197 , -0.41032213,  0.2857197 , -0.41032213,\n        0.2857197 , -0.41032213,  0.2857197 ]), np.float64(-0.41032213012035834))
E            +      where &lt;function isclose at 0xfffff5b2d870&gt; = np.isclose

tests/utils/test_eig_tools_core.py:39: AssertionError
=========================== short test summary info ============================
FAILED tests/test_api_linalg.py::test_eigsh_and_eigh - assert np.False_
FAILED tests/utils/test_eig_tools.py::test_eigh_projector - assert np.False_
FAILED tests/utils/test_eig_tools_core.py::test_eigh_projector - assert np.False_
======================== 3 failed, 93 passed in 22.21s =========================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- python313Packages.atomman
- python313Packages.atomman.dist
- python313Packages.phonopy
- python313Packages.phonopy.dist
- python313Packages.symfc
- python313Packages.symfc.dist
- python314Packages.phonopy
- python314Packages.phonopy.dist
- python314Packages.symfc
- python314Packages.symfc.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 10 packages built:

- python313Packages.atomman
- python313Packages.atomman.dist
- python313Packages.phonopy
- python313Packages.phonopy.dist
- python313Packages.symfc
- python313Packages.symfc.dist
- python314Packages.phonopy
- python314Packages.phonopy.dist
- python314Packages.symfc
- python314Packages.symfc.dist
