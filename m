From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.mypy-boto3-*: updates
Date: Wed, 21 Jan 2026 12:19:09 +0000
Message-ID: <482223.c3777801791@nixpkgs.nixlore.dev>
In-Reply-To: <482223@nixpkgs.nixlore.dev>
References: <482223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482223#issuecomment-3777801791
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482223`
Commit: `6835630aff1d89b7a6d9b290e6ba206693eddfff`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 24 packages built:

- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-autoscaling
- python313Packages.mypy-boto3-autoscaling.dist
- python313Packages.mypy-boto3-keyspaces
- python313Packages.mypy-boto3-keyspaces.dist
- python313Packages.mypy-boto3-verifiedpermissions
- python313Packages.mypy-boto3-verifiedpermissions.dist
- python313Packages.types-aiobotocore
- python313Packages.types-aiobotocore.dist
- python314Packages.boto3-stubs
- python314Packages.boto3-stubs.dist
- python314Packages.botocore-stubs
- python314Packages.botocore-stubs.dist
- python314Packages.mypy-boto3-autoscaling
- python314Packages.mypy-boto3-autoscaling.dist
- python314Packages.mypy-boto3-keyspaces
- python314Packages.mypy-boto3-keyspaces.dist
- python314Packages.mypy-boto3-verifiedpermissions
- python314Packages.mypy-boto3-verifiedpermissions.dist
- python314Packages.types-aiobotocore
- python314Packages.types-aiobotocore.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>tests/unit/local/docker/test_durable_lambda_container.py::TestDurableLambdaContainer::test_write_execution_result_to_stdout_3_none_details
[gw2] [100%] PASSED tests/unit/local/docker/test_durable_lambda_container.py::TestDurableLambdaContainer::test_write_execution_result_to_stdout_3_none_details

=================================== FAILURES ===================================
____________ TestSamConfig.test_add_params_from_different_cmd_names ____________
[gw13] linux -- Python 3.13.11 /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13

self = &lt;tests.unit.lib.samconfig.test_samconfig.TestSamConfig testMethod=test_add_params_from_different_cmd_names&gt;

    def test_add_params_from_different_cmd_names(self):
        self._update_samconfig(cmd_names=[&quot;myCommand1&quot;], section=&quot;mySection&quot;, key=&quot;port&quot;, value=&quot;ABC&quot;, env=&quot;myEnv&quot;)
&gt;       self.assertEqual(
            {&quot;port&quot;: &quot;ABC&quot;}, self.samconfig.get_all(cmd_names=[&quot;myCommand1&quot;], section=&quot;mySection&quot;, env=&quot;myEnv&quot;)
        )
E       AssertionError: {&#x27;port&#x27;: &#x27;ABC&#x27;} != {&#x27;testKey1&#x27;: &#x27;ValueFromGlobal1&#x27;, &#x27;port&#x27;: &#x27;ABC&#x27;}

tests/unit/lib/samconfig/test_samconfig.py:85: AssertionError
=========================== short test summary info ============================
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_add_params_from_different_cmd_names - AssertionError: {&#x27;port&#x27;: &#x27;ABC&#x27;} != {&#x27;testKey1&#x27;: &#x27;ValueFromGlobal1&#x27;, &#x27;port&#x27;:...
================= 1 failed, 5588 passed, 12 skipped in 16.97s ==================</pre>
