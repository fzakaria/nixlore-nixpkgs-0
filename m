From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mlxtend
Date: Sun, 27 Sep 2026 20:30:29 +0000
Message-ID: <567630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567630
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

build it

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/617y2m88sjwyx93z91irxm04zk7hnccc-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/config/_appl>
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-file>

        By 2027-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/617y2m88sjwyx93z91irxm04zk7hnccc-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/config/_appl>
!!
...skipping...

mlxtend/classifier/tests/test_stacking_classifier.py: 1 warning
mlxtend/evaluate/tests/test_combined_ftest_5x2cv.py: 4 warnings
mlxtend/evaluate/tests/test_paired_ttest_5x2cv.py: 4 warnings
mlxtend/evaluate/tests/test_paired_ttest_kfold.py: 8 warnings
mlxtend/evaluate/tests/test_paired_ttest_resampled.py: 4 warnings
  /nix/store/6pg5aggq6wz2rzlhgc7j6a5zlrnybrrm-python3.13-scikit-learn-1.9.0/lib/python3.13/site-packages/sklearn/linear_model>
  STOP: TOTAL NO. OF ITERATIONS REACHED LIMIT
  
  Increase the number of iterations to improve the convergence (max_iter=100).
  You might also want to scale the data as shown in:
      https://scikit-learn.org/stable/modules/preprocessing.html
  Please also refer to the documentation for alternative solver options:
      https://scikit-learn.org/stable/modules/linear_model.html#logistic-regression
    n_iter_i = _check_optimize_result(

mlxtend/classifier/tests/test_stacking_classifier.py: 11 warnings
mlxtend/classifier/tests/test_stacking_cv_classifier.py: 11 warnings
  /nix/store/6pg5aggq6wz2rzlhgc7j6a5zlrnybrrm-python3.13-scikit-learn-1.9.0/lib/python3.13/site-packages/sklearn/utils/deprec>
    warnings.warn(msg, category=FutureWarning)

mlxtend/evaluate/tests/test_counterfactual.py::test__medium_lambda
  /build/source/build/lib/mlxtend/evaluate/counterfactual.py:116: UserWarning: Maximum number of function evaluations has bee>
    warnings.warn(res["message"])

mlxtend/evaluate/tests/test_holdout.py::test_randomholdoutsplit_in_sfs
mlxtend/evaluate/tests/test_holdout.py::test_predefinedholdoutsplit_in_sfs
  /build/source/build/lib/mlxtend/feature_selection/sequential_feature_selector.py:912: SmallSampleWarning: One or more sampl>
    std_err = scipy.stats.sem(ary)

mlxtend/frequent_patterns/tests/test_association_rules.py::test_datatypes
mlxtend/frequent_patterns/tests/test_association_rules.py::test_conviction
mlxtend/frequent_patterns/tests/test_association_rules.py::test_confidence
mlxtend/frequent_patterns/tests/test_association_rules.py::test_representativity
mlxtend/frequent_patterns/tests/test_association_rules.py::test_jaccard
mlxtend/frequent_patterns/tests/test_association_rules.py::test_kulczynski
mlxtend/frequent_patterns/tests/test_association_rules.py::test_frozenset_selection
mlxtend/frequent_patterns/tests/test_association_rules.py::test_override_metric_with_support
  /build/source/build/lib/mlxtend/frequent_patterns/association_rules.py:184: RuntimeWarning: invalid value encountered in di>
    cert_metric = np.where(certainty_denom == 0, 0, certainty_num / certainty_denom)

mlxtend/frequent_patterns/tests/test_association_rules.py::test_certainty
  /build/source/build/lib/mlxtend/frequent_patterns/association_rules.py:184: RuntimeWarning: invalid value encountered in sc>
    cert_metric = np.where(certainty_denom == 0, 0, certainty_num / certainty_denom)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED mlxtend/classifier/tests/test_ensemble_vote_classifier.py::test_sample_weight - AssertionError: max diff is 0.1333
FAILED mlxtend/classifier/tests/test_stacking_classifier.py::test_sample_weight - AssertionError: max diff is 0.7115
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_sample_weight - AssertionError: max diff is 0.4160
FAILED mlxtend/feature_selection/tests/test_exhaustive_feature_selector.py::test_fit_params - assert np.float64(0.96) == 0.95>
= 4 failed, 647 passed, 1 skipped, 49 deselected, 137 warnings in 81.97s (0:01:21) =
```

### Additional context

fails on 313 and 314, on 0.24.0 and 0.25.0. ryan update https://github.com/NixOS/nixpkgs/pull/530007 passes but fails when merged down onto master

the test failures look like precision drivers which is a bit annoying

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.7, NixOS, 26.11 (Zokor), 26.11.20260922.6774f7b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/philip/.cache/nixpkgs-review/pr-567618/nixpkgs`

### Notify maintainers

@evax 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567630
