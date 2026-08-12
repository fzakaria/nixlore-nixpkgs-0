From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Wed, 12 Aug 2026 15:26:24 +0000
Message-ID: <543845.rc3767807882@nixpkgs.nixlore.dev>
In-Reply-To: <543845.patch.366542b7fa7c@nixpkgs.nixlore.dev>
References: <543845@nixpkgs.nixlore.dev> <543845.patch.366542b7fa7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543845#discussion_r3767807882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skggm/default.nix b/pkgs/development/python-modules/skggm/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +  # Several upstream test modules are incompatible with modern scikit-learn
> +  # (>=1.8) and fail at import/collection time. In particular they still do
> +  # `from sklearn.utils._testing import assert_raises`, which was removed
> +  # upstream. skggm has not been updated for this, so the affected
> +  # test files are disabled
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook

```suggestion
    flaky-test
    pytestCheckHook
```


```
[301](https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/31611258824/job/94164260219#step:6:1303)
  python3.13-nilearn> ==================================== ERRORS ====================================
  python3.13-nilearn> ___ ERROR collecting nilearn/connectome/tests/test_connectivity_matrices.py ____
  python3.13-nilearn> 'flaky' not found in `markers` configuration option
  python3.13-nilearn> ___ ERROR collecting nilearn/connectome/tests/test_connectivity_matrices.py ____
  python3.13-nilearn> 'flaky' not found in `markers` configuration option
  python3.13-nilearn> ______ ERROR collecting nilearn/connectome/tests/test_group_sparse_cov.py ______
  python3.13-nilearn> 'flaky' not found in `markers` configuration option
  python3.13-nilearn> ______ ERROR collecting nilearn/connectome/tests/test_group_sparse_cov.py ______
  python3.13-nilearn> 'flaky' not found in `markers` configuration option
```
