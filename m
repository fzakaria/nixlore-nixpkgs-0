From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mypy-boto3-*: updates
Date: Wed, 31 Dec 2025 11:28:16 +0000
Message-ID: <475539.c3702022029@nixpkgs.nixlore.dev>
In-Reply-To: <475539@nixpkgs.nixlore.dev>
References: <475539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475539#issuecomment-3702022029
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475539`
Commit: `2ac6f70cdf29b39532ab7fa58c16b6d133d448cc`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist

  :white_check_mark: 20 packages built:

- python313Packages.boto3-stubs
- python313Packages.boto3-stubs.dist
- python313Packages.botocore-stubs
- python313Packages.botocore-stubs.dist
- python313Packages.mypy-boto3-connect
- python313Packages.mypy-boto3-connect.dist
- python313Packages.mypy-boto3-kafkaconnect
- python313Packages.mypy-boto3-kafkaconnect.dist
- python313Packages.types-aiobotocore
- python313Packages.types-aiobotocore.dist
- python314Packages.boto3-stubs
- python314Packages.boto3-stubs.dist
- python314Packages.botocore-stubs
- python314Packages.botocore-stubs.dist
- python314Packages.mypy-boto3-connect
- python314Packages.mypy-boto3-connect.dist
- python314Packages.mypy-boto3-kafkaconnect
- python314Packages.mypy-boto3-kafkaconnect.dist
- python314Packages.types-aiobotocore
- python314Packages.types-aiobotocore.dist

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>            filename = DEFAULT_CONFIG_FILE + extension
            config = SamConfig(self.config_dir, filename=filename)
            config.put(  # put some config options so it creates the file
                cmd_names=[&quot;any&quot;, &quot;command&quot;], section=&quot;section&quot;, key=&quot;key&quot;, value=&quot;value&quot;
            )
            config.flush()
            config_files.append(config)

        while extensions_in_priority:
            config = SamConfig(self.config_dir)
            next_priority = extensions_in_priority.pop(0)
&gt;           self.assertEqual(config.filepath, Path(self.config_dir, DEFAULT_CONFIG_FILE + next_priority))
E           AssertionError: PosixPath(&#x27;/build/source/samconfig.yaml&#x27;) != PosixPath(&#x27;/build/source/samconfig.toml&#x27;)

tests/unit/lib/samconfig/test_samconfig.py:274: AssertionError
------------------------------ Captured log call -------------------------------
INFO     samcli.lib.config.samconfig:samconfig.py:274 More than one samconfig file found; using samconfig.yaml. To use another config file, please specify it using the &#x27;--config-file&#x27; flag.
=========================== short test summary info ============================
FAILED tests/unit/lib/samconfig/test_samconfig.py::TestSamConfig::test_config_priority - AssertionError: PosixPath(&#x27;/build/source/samconfig.yaml&#x27;) != PosixPath(&#x27;/bu...
================= 1 failed, 5744 passed, 20 skipped in 16.36s ==================</pre>
