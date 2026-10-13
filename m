From: "gamma3591" <gamma3591@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli: failure to get information on key inside keyvault
Date: Tue, 13 Oct 2026 08:58:18 +0000
Message-ID: <573534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573534
X-GitHub-Login: gamma3591
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When trying to get information on a key in a key vault in azure with azure-cli version 2.91, an error of format is raised: `'KeyProperties' object has no attribute 'key_size'`.

### Steps to reproduce

Once logged in in a azure subscription with a key inside of a keyvault, run:
`nix run github:nixos/nixpkgs/nixos-unstable\#azure-cli -- keyvault key list --vault-name name-of-keyvault`

### Expected behaviour

The command shouldn't return an error, but give back the expected list of keys

### Screenshots

_No response_

### Relevant log output
```console
DEBUG: cli.azure.cli.core.sdk.policies:     'X-Content-Type-Options': 'nosniff'
DEBUG: cli.azure.cli.core.sdk.policies:     'Strict-Transport-Security': 'max-age=31536000;includeSubDomains'
DEBUG: cli.azure.cli.core.sdk.policies:     'Date': 'Tue, 13 Oct 2026 08:53:57 GMT'
DEBUG: cli.azure.cli.core.sdk.policies:     'Content-Length': '264'
DEBUG: cli.azure.cli.core.sdk.policies: Response content:
DEBUG: cli.azure.cli.core.sdk.policies: {"value":[{"kid":"~~~~~~~","attributes":{"enabled":true,"key_size":3072,"created":1791819396,"updated":1791819396,"recoveryLevel":"Recoverable","recoverableDays":90,"exportable":false,"hsmPlatform":"0"}}],"nextLink":null}
DEBUG: cli.azure.cli.core.azclierror: Traceback (most recent call last):
  File "/nix/store/nb2nksci714nxkhq4w6c9rmw1pa6hk2r-python3.14-azure-cli-2.91.0/lib/python3.14/site-packages/azure/cli/command_modules/keyvault/_command_type.py", line 113, in keyvault_command_handler
    return _encode_hex(transform_result(result, **{**command_args, 'kv_transform': True}))
                       ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nb2nksci714nxkhq4w6c9rmw1pa6hk2r-python3.14-azure-cli-2.91.0/lib/python3.14/site-packages/azure/cli/command_modules/keyvault/_transformers.py", line 12, in _multi_transformers
    output = t(output, **command_args)
  File "/nix/store/nb2nksci714nxkhq4w6c9rmw1pa6hk2r-python3.14-azure-cli-2.91.0/lib/python3.14/site-packages/azure/cli/command_modules/keyvault/_transformers.py", line 104, in transform_key_list_output
    k['keySize'] = key.key_size
                   ^^^^^^^^^^^^
AttributeError: 'KeyProperties' object has no attribute 'key_size'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/a5jsasvb0knpqrf66f8lh1g68i0rl7df-python3.14-knack-0.14.0/lib/python3.14/site-packages/knack/cli.py", line 233, in invoke
    cmd_result = self.invocation.execute(args)
  File "/nix/store/y6cq96mh5v53434ksrf4ws6wa40m13qa-python3.14-azure-cli-core-2.91.0/lib/python3.14/site-packages/azure/cli/core/commands/__init__.py", line 677, in execute
    raise ex
  File "/nix/store/y6cq96mh5v53434ksrf4ws6wa40m13qa-python3.14-azure-cli-core-2.91.0/lib/python3.14/site-packages/azure/cli/core/commands/__init__.py", line 820, in _run_jobs_serially
    results.append(self._run_job(expanded_arg, cmd_copy))
                   ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/y6cq96mh5v53434ksrf4ws6wa40m13qa-python3.14-azure-cli-core-2.91.0/lib/python3.14/site-packages/azure/cli/core/commands/__init__.py", line 789, in _run_job
    result = cmd_copy(params)
  File "/nix/store/y6cq96mh5v53434ksrf4ws6wa40m13qa-python3.14-azure-cli-core-2.91.0/lib/python3.14/site-packages/azure/cli/core/commands/__init__.py", line 335, in __call__
    return self.handler(*args, **kwargs)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/nb2nksci714nxkhq4w6c9rmw1pa6hk2r-python3.14-azure-cli-2.91.0/lib/python3.14/site-packages/azure/cli/command_modules/keyvault/_command_type.py", line 135, in keyvault_command_handler
    return keyvault_exception_handler(ex)
  File "/nix/store/nb2nksci714nxkhq4w6c9rmw1pa6hk2r-python3.14-azure-cli-2.91.0/lib/python3.14/site-packages/azure/cli/command_modules/keyvault/_command_type.py", line 49, in keyvault_exception_handler
    raise CLIError(ex)
knack.util.CLIError: 'KeyProperties' object has no attribute 'key_size'

ERROR: cli.azure.cli.core.azclierror: 'KeyProperties' object has no attribute 'key_size'
ERROR: az_command_data_logger: 'KeyProperties' object has no attribute 'key_size'
DEBUG: cli.knack.cli: Event: Cli.PostExecute [<function AzCliLogging.deinit_cmd_metadata_logging at 0x79104a58cd50>]
INFO: az_command_data_logger: exit code: 1
INFO: cli.__main__: Command ran in 3.026 seconds (init: 0.192, invoke: 2.835)
INFO: telemetry.main: Begin splitting cli events and extra events, total events: 1
INFO: telemetry.main: Finish splitting cli events and extra events, cli events: 1
INFO: telemetry.save: Save telemetry record of length 4270 in cache file under /home/gamma/.azure/telemetry/20261013095357316
INFO: telemetry.main: Begin creating telemetry upload process.
INFO: telemetry.process: Creating upload process: "/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14 /nix/store/1rj7wbnf6ng95fk2lnqj8vs4b4vikx4n-python3.14-azure-cli-telemetry-1.1.0/lib/python3.14/site-packages/azure/cli/telemetry/__init__.py /home/gamma/.azure /home/gamma/.azure/telemetry/20261013095357316"
INFO: telemetry.process: Return from creating process 100497
INFO: telemetry.main: Finish creating telemetry upload process.
```
### Additional context

This error is probably linked to a version of `python314Packages.azure-keyvault-keys`, qhich is in version 4.11.1, while it is in version 4.12.0b2 in the azure-cli requirements: https://github.com/Azure/azure-cli/blob/da4c0548a2725ea3d08b1d94b8e7fa1b0b07256e/src/azure-cli/requirements.py3.Linux.txt#L17

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.11 (Zokor), 26.11.20261010.6510408`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/rhsxvv1380jmchb5p3a43d24mhlmp2ry-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573534
