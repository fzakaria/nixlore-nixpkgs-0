From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-awscrt: 0.31.0 -> 0.31.1
Date: Mon, 19 Jan 2026 21:14:45 +0000
Message-ID: <481362.c3770137514@nixpkgs.nixlore.dev>
In-Reply-To: <481362@nixpkgs.nixlore.dev>
References: <481362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481362#issuecomment-3770137514
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481362`
Commit: `cdb9fed9307fb4ff2be0f56f535f3197ceee8272`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 16 packages built:

- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.types-aiobotocore
- python313Packages.types-aiobotocore.dist
- python313Packages.types-awscrt
- python313Packages.types-awscrt.dist
- python314Packages.boto3-stubs
- python314Packages.boto3-stubs.dist
- python314Packages.botocore-stubs
- python314Packages.botocore-stubs.dist
- python314Packages.types-aiobotocore
- python314Packages.types-aiobotocore.dist
- python314Packages.types-awscrt
- python314Packages.types-awscrt.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>___________ TestSamConfig.test_config_uses_default_if_none_provided ____________
[gw10] linux -- Python 3.13.11 /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13

self = &lt;tests.unit.lib.samconfig.test_samconfig.TestSamConfig testMethod=test_config_uses_default_if_none_provided&gt;

    def test_config_uses_default_if_none_provided(self):
        self.samconfig = SamConfig(self.config_dir)
        self.samconfig.put(  # put some config options so it creates the file
            cmd_names=[&quot;any&quot;, &quot;command&quot;], section=&quot;section&quot;, key=&quot;key&quot;, value=&quot;value&quot;
        )
        self.samconfig.flush()

&gt;       self.assertTrue(Path(self.config_dir, DEFAULT_CONFIG_FILE_NAME).exists())
E       AssertionError: False is not true

tests/unit/lib/samconfig/test_samconfig.py:257: AssertionError
=========================== short test summary info ============================
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_config_priority - AssertionError: PosixPath(&#x27;/build/source/samconfig.toml&#x27;) != PosixPath(&#x27;/bu...
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_config_uses_default_if_none_provided - AssertionError: False is not true
================= 2 failed, 5587 passed, 12 skipped in 17.15s ==================</pre>
