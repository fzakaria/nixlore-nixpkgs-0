From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gpytorch: relax mpmath
Date: Thu, 21 May 2026 13:48:12 +0000
Message-ID: <522614.c4508895111@nixpkgs.nixlore.dev>
In-Reply-To: <522614@nixpkgs.nixlore.dev>
References: <522614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522614#issuecomment-4508895111
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522614`
Commit: `5476d3d39818b406788baf554ffb66600c12a583`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python314Packages.ax-platform
- python314Packages.ax-platform.dist

  :white_check_mark: 16 packages built:

- python313Packages.botorch
- python313Packages.botorch.dist
- python313Packages.gpytorch
- python313Packages.gpytorch.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python314Packages.botorch
- python314Packages.botorch.dist
- python314Packages.gpytorch
- python314Packages.gpytorch.dist
- python314Packages.optuna-dashboard
- python314Packages.optuna-dashboard.dist
- python314Packages.syne-tune
- python314Packages.syne-tune.dist

---

Error logs: `x86_64-linux`

python313Packages.ax-platform
<pre>
ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning: invalid value encountered in sqrt
    return (r_hat, np.sqrt(var))

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/s6mi3rmxpi58idwql0rjmaw2f6k9nar0-python3.13-botorch-0.17.2/lib/python3.13/site-packages/botorch/acquisition/analytic.py:343: NumericsWarning: ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.
    legacy_ei_numerics_warning(legacy_name=type(self).__name__)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_cross_validation.py::CrossValidationTest::test_efficient_loo_cv_with_fully_bayesian_model - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
SUBFAILED[fit_tracking_metrics=True, surrogate_spec=SurrogateSpec(model_configs=[ModelConfig(botorch_model_class=&lt;class &#x27;botorch.models.gp_regression.SingleTaskGP&#x27;&gt;, model_options={}, mll_class=None, mll_options={}, input_transform_classes=&lt;class &#x27;botorch.utils.types.DEFAULT&#x27;&gt;, input_transform_options={}, outcome_transform_classes=[&lt;class &#x27;botorch.models.transforms.outcome.Standardize&#x27;&gt;], outcome_transform_options={}, covar_module_class=None, covar_module_options={}, likelihood_class=None, likelihood_options={}, name=&#x27;STGP&#x27;), ModelConfig(botorch_model_class=&lt;class &#x27;botorch.models.map_saas.AdditiveMapSaasSingleTaskGP&#x27;&gt;, model_options={}, mll_class=None, mll_options={}, input_transform_classes=&lt;class &#x27;botorch.utils.types.DEFAULT&#x27;&gt;, input_transform_options={}, outcome_transform_classes=[&lt;class &#x27;botorch.models.transforms.outcome.Standardize&#x27;&gt;], outcome_transform_options={}, covar_module_class=None, covar_module_options={}, likelihood_class=None, likelihood_options={}, name=&#x27;SAAS&#x27;)], metric_to_model_configs={}, eval_criterion=&#x27;MSE&#x27;, outcomes=[], allow_batched_models=True, use_posterior_predictive=False, num_folds=10)] ax/adapter/tests/test_torch_adapter.py::TorchAdapterTest::test_fitting_auxiliary_experiment_dataset - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/analysis/tests/test_overview.py::TestOverview::test_online - AssertionError: 1 != 0
SUBFAILED[jit_compile: False, use_input_warping: False, disable_progbar: False] ax/generation_strategy/tests/test_dispatch_utils.py::TestDispatchUtils::test_saas_options - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
== 4 failed, 1929 passed, 146 deselected, 2047 warnings in 2574.08s (0:42:54) ==</pre>

python314Packages.ax-platform
<pre>
ax/utils/stats/tests/test_math_utils.py::RelativizeTest::test_relativize_with_covariance
  /build/source/ax/utils/stats/math_utils.py:115: RuntimeWarning: invalid value encountered in sqrt
    return (r_hat, np.sqrt(var))

ax/utils/testing/tests/test_mock.py::TestMock::test_optimize_with_nsgaii_mocks
  /nix/store/p2xpk6bx0diywv8ilpfy1j3fswsly0vk-python3.14-botorch-0.17.2/lib/python3.14/site-packages/botorch/acquisition/analytic.py:343: NumericsWarning: ExpectedImprovement has known numerical issues that lead to suboptimal optimization performance. It is strongly recommended to simply replace

  	 ExpectedImprovement 	 --&gt; 	 LogExpectedImprovement

  instead, which fixes the issues and has the same API. See https://arxiv.org/abs/2310.20708 for details.
    legacy_ei_numerics_warning(legacy_name=type(self).__name__)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED ax/adapter/tests/test_cross_validation.py::CrossValidationTest::test_efficient_loo_cv_with_fully_bayesian_model - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
SUBFAILED[fit_tracking_metrics=True, surrogate_spec=SurrogateSpec(model_configs=[ModelConfig(botorch_model_class=&lt;class &#x27;botorch.models.gp_regression.SingleTaskGP&#x27;&gt;, model_options={}, mll_class=None, mll_options={}, input_transform_classes=&lt;class &#x27;botorch.utils.types.DEFAULT&#x27;&gt;, input_transform_options={}, outcome_transform_classes=[&lt;class &#x27;botorch.models.transforms.outcome.Standardize&#x27;&gt;], outcome_transform_options={}, covar_module_class=None, covar_module_options={}, likelihood_class=None, likelihood_options={}, name=&#x27;STGP&#x27;), ModelConfig(botorch_model_class=&lt;class &#x27;botorch.models.map_saas.AdditiveMapSaasSingleTaskGP&#x27;&gt;, model_options={}, mll_class=None, mll_options={}, input_transform_classes=&lt;class &#x27;botorch.utils.types.DEFAULT&#x27;&gt;, input_transform_options={}, outcome_transform_classes=[&lt;class &#x27;botorch.models.transforms.outcome.Standardize&#x27;&gt;], outcome_transform_options={}, covar_module_class=None, covar_module_options={}, likelihood_class=None, likelihood_options={}, name=&#x27;SAAS&#x27;)], metric_to_model_configs={}, eval_criterion=&#x27;MSE&#x27;, outcomes=[], allow_batched_models=True, use_posterior_predictive=False, num_folds=10)] ax/adapter/tests/test_torch_adapter.py::TorchAdapterTest::test_fitting_auxiliary_experiment_dataset - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
FAILED ax/analysis/tests/test_overview.py::TestOverview::test_online - AssertionError: 1 != 0
SUBFAILED[jit_compile: False, use_input_warping: False, disable_progbar: False] ax/generation_strategy/tests/test_dispatch_utils.py::TestDispatchUtils::test_saas_options - TimeoutError: Test took longer than 120 seconds. To see a profiler output, set `TestCase.PROFILE_TESTS` to `True`. To specify a reason for a long running test, utilize the @ax_long_test decorator. If your test is long because it&#x27;s doing modeling, please use the @mock_botorch_optimize decorator and see if that helps.
== 4 failed, 1929 passed, 146 deselected, 2049 warnings in 2569.60s (0:42:49) ==</pre>
