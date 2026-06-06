From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-boto3-*: updates
Date: Sat, 06 Jun 2026 09:21:16 +0000
Message-ID: <528691.c4638093725@nixpkgs.nixlore.dev>
In-Reply-To: <528691@nixpkgs.nixlore.dev>
References: <528691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528691#issuecomment-4638093725
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528691`
Commit: `8013ec4da1c601ffc6e1ba9c6428b76da0d1274d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- aws-sam-cli

  :white_check_mark: 12 packages built:

- python313Packages.boto3-stubs
- python313Packages.mypy-boto3-emr-serverless
- python313Packages.mypy-boto3-mediaconvert
- python313Packages.mypy-boto3-payment-cryptography
- python313Packages.mypy-boto3-quicksight
- python313Packages.mypy-boto3-sagemaker
- python314Packages.boto3-stubs
- python314Packages.mypy-boto3-emr-serverless
- python314Packages.mypy-boto3-mediaconvert
- python314Packages.mypy-boto3-payment-cryptography
- python314Packages.mypy-boto3-quicksight
- python314Packages.mypy-boto3-sagemaker

---

aws-sam-cli
<pre>
self = &lt;tests.unit.lib.samconfig.test_samconfig.TestSamConfig testMethod=test_param_overwrite&gt;

    def test_param_overwrite(self):
        self._update_samconfig(cmd_names=[&quot;myCommand&quot;], section=&quot;mySection&quot;, key=&quot;port&quot;, value=5401, env=&quot;myEnv&quot;)
        self.assertEqual(
            {&quot;port&quot;: 5401}, self.samconfig.get_all(cmd_names=[&quot;myCommand&quot;], section=&quot;mySection&quot;, env=&quot;myEnv&quot;)
        )
&gt;       self._update_samconfig(cmd_names=[&quot;myCommand&quot;], section=&quot;mySection&quot;, key=&quot;port&quot;, value=5402, env=&quot;myEnv&quot;)

tests/unit/lib/samconfig/test_samconfig.py:65:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/unit/lib/samconfig/test_samconfig.py:47: in _update_samconfig
    self._check_config_file()
tests/unit/lib/samconfig/test_samconfig.py:37: in _check_config_file
    self.assertTrue(self.samconfig.exists())
E   AssertionError: False is not true
=========================== short test summary info ============================
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_param_overwrite - AssertionError: False is not true
======= 1 failed, 7825 passed, 12 skipped, 28 subtests passed in 28.72s ========</pre>
