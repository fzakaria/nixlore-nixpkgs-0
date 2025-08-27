From: "JimAlexBerger" <JimAlexBerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: azure-cli
Date: Wed, 27 Aug 2025 13:36:20 +0000
Message-ID: <437525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437525
X-GitHub-Login: JimAlexBerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

azure-cli fails to build on unstable because of python3.13-azure-multiapi-storage.

python3.13-azure-multiapi-storage had a build failure #437044 resulting in azure-cli failing to build fixed in [PR #437062](https://github.com/NixOS/nixpkgs/pull/437062) 

That PR is still not merged, but azure-cli now fails to build on that branch.

1. Checkout the branch azure-multiapi-storage/fix-import-check
2. nix build .#azure-cli

### Can Hydra reproduce this build failure?

Yes

### Link to Hydra build job

[306085006](https://hydra.nixos.org/build/306085006)

### Relevant log output

```console
azure-cli> Error occurred loading commands!
azure-cli> 
azure-cli> The command failed with an unexpected error. Here is the traceback:
azure-cli> Attribute managed_clusters does not exist.
azure-cli> Traceback (most recent call last):
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/profiles/_shared.py", line 299, in __getattr__
azure-cli>     return self._operations_groups_value[item]
azure-cli>            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
azure-cli> KeyError: 'managed_clusters'
azure-cli> 
azure-cli> During handling of the above exception, another exception occurred:
azure-cli> 
azure-cli> Traceback (most recent call last):
azure-cli>   File "/nix/store/ai8v427i2jwj997k8v0sm72zaxc8grcr-python3.13-knack-0.12.0/lib/python3.13/site-packages/knack/cli.py", line 233, in invoke
azure-cli>     cmd_result = self.invocation.execute(args)
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 666, in execute
azure-cli>     raise ex
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 734, in _run_jobs_serially
azure-cli>     results.append(self._run_job(expanded_arg, cmd_copy))
azure-cli>                    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 703, in _run_job
azure-cli>     result = cmd_copy(params)
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 336, in __call__
azure-cli>     return self.handler(*args, **kwargs)
azure-cli>            ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 120, in handler
azure-cli>     return op(**command_args)
azure-cli>   File "/build/azure-cli-2.75.0-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 245, in check_cli
azure-cli>     raise ex
azure-cli>   File "/build/azure-cli-2.75.0-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 240, in check_cli
azure-cli>     create_invoker_and_load_cmds_and_args(cmd.cli_ctx)
azure-cli>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/file_util.py", line 74, in create_invoker_and_load_cmds_and_args
azure-cli>     invoker.commands_loader.load_arguments()
azure-cli>     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/__init__.py", line 548, in load_arguments
azure-cli>     cmd.load_arguments()  # this loads the arguments via reflection
azure-cli>     ~~~~~~~~~~~~~~~~~~^^
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 321, in load_arguments
azure-cli>     super().load_arguments()
azure-cli>     ~~~~~~~~~~~~~~~~~~~~~~^^
azure-cli>   File "/nix/store/ai8v427i2jwj997k8v0sm72zaxc8grcr-python3.13-knack-0.12.0/lib/python3.13/site-packages/knack/commands.py", line 104, in load_arguments
azure-cli>     cmd_args = self.arguments_loader()
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 124, in arguments_loader
azure-cli>     op = self.get_op_handler(self.op_path)
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 54, in get_op_handler
azure-cli>     get_versioned_sdk_path(self.cli_ctx.cloud.profile, rt,
azure-cli>     ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
azure-cli>                            operation_group=self.operation_group))
azure-cli>                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/profiles/_shared.py", line 503, in get_versioned_sdk_path
azure-cli>     api_version = getattr(api_version, operation_group)
azure-cli>   File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/profiles/_shared.py", line 301, in __getattr__
azure-cli>     raise AttributeError('Attribute {} does not exist.'.format(item))
azure-cli> AttributeError: Attribute managed_clusters does not exist.
azure-cli> To check existing issues, please visit: https://github.com/Azure/azure-cli/issues
```

### Additional context

_No response_

### System metadata


    system: "x86_64-linux"
    host os: Linux 6.16.3-arch1-1, Arch Linux, noversion, rolling
    multi-user?: yes
    sandbox: yes
    version: `nix-env (Lix, like Nix) 2.93.2


### Notify maintainers

@katexochen @ulrikstrid

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437525
