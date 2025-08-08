From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-cli: 2.75.0 -> 2.76.0
Date: Fri, 08 Aug 2025 13:46:47 +0000
Message-ID: <432016.c3167979749@nixpkgs.nixlore.dev>
In-Reply-To: <432016@nixpkgs.nixlore.dev>
References: <432016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432016#issuecomment-3167979749
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Self test is currently failing with the following import error:
```
Running CLI self-test.

Loading all commands and arguments...
/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/aaz/_command.py:52: FutureWarning: functools.partial will be a method descriptor in future Python versions; wrap it in staticmethod() if you want to preserve the old behavior
  if self.AZ_EXPERIMENTAL_INFO:
/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/aaz/_command.py:53: FutureWarning: functools.partial will be a method descriptor in future Python versions; wrap it in staticmethod() if you want to preserve the old behavior
  self.group_kwargs['experimental_info'] = self.AZ_EXPERIMENTAL_INFO(cli_ctx=self.cli_ctx)
/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/aaz/_command.py:134: FutureWarning: functools.partial will be a method descriptor in future Python versions; wrap it in staticmethod() if you want to preserve the old behavior
  if self.AZ_EXPERIMENTAL_INFO:
/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/aaz/_command.py:135: FutureWarning: functools.partial will be a method descriptor in future Python versions; wrap it in staticmethod() if you want to preserve the old behavior
  self.experimental_info = self.AZ_EXPERIMENTAL_INFO(cli_ctx=self.cli_ctx)
/build/azure-cli-2.76.0-src/src/azure-cli/azure/cli/command_modules/network/aaz/latest/network/network_watcher/packet_capture/_create.py:21: SyntaxWarning: invalid escape sequence '\C'
  az network network-watcher packet-capture create --network-watcher-name "NetworkWatcher_eastus2euap" --packet-capture-name "clitestpcap" --resource-group "NetworkWatcherRG" --storage-location '{"storageId": "/subscriptions//resourceGroups//providers/Microsoft.Storage/storageAccounts/", "filePath": "C:\Captures\testByCli.cap"}' --target "/subscriptions/*****/resourceGroups//providers/Microsoft.Compute/virtualMachines/testVmName"
Error occurred loading commands!

The command failed with an unexpected error. Here is the traceback:
No module named 'azure.mgmt.resource.deployments'
Traceback (most recent call last):
  File "/nix/store/xgllc8h8d9sxvw09f637hdnyii0zi9h7-python3.13-knack-0.12.0/lib/python3.13/site-packages/knack/cli.py", line 233, in invoke
    cmd_result = self.invocation.execute(args)
  File "/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 666, in execute
    raise ex
  File "/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 734, in _run_jobs_serially
    results.append(self._run_job(expanded_arg, cmd_copy))
                   ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 703, in _run_job
    result = cmd_copy(params)
  File "/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 336, in __call__
    return self.handler(*args, **kwargs)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 120, in handler
    return op(**command_args)
  File "/build/azure-cli-2.76.0-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 252, in check_cli
    raise ex
  File "/build/azure-cli-2.76.0-src/src/azure-cli/azure/cli/command_modules/profile/custom.py", line 247, in check_cli
    create_invoker_and_load_cmds_and_args(cmd.cli_ctx)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/file_util.py", line 74, in create_invoker_and_load_cmds_and_args
    invoker.commands_loader.load_arguments()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/__init__.py", line 548, in load_arguments
    cmd.load_arguments()  # this loads the arguments via reflection
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 321, in load_arguments
    super().load_arguments()
    ~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/xgllc8h8d9sxvw09f637hdnyii0zi9h7-python3.13-knack-0.12.0/lib/python3.13/site-packages/knack/commands.py", line 104, in load_arguments
    cmd_args = self.arguments_loader()
  File "/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 124, in arguments_loader
    op = self.get_op_handler(self.op_path)
  File "/nix/store/wh6jjhkcifsaxl2pn8v8hi1mza6xmkxw-python3.13-azure-cli-core-2.76.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 59, in get_op_handler
    handler = import_module(mod_to_import)
  File "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/build/azure-cli-2.76.0-src/src/azure-cli/azure/cli/command_modules/appservice/appservice_environment.py", line 12, in <module>
    from azure.mgmt.resource.deployments.models import (DeploymentProperties, Deployment)
ModuleNotFoundError: No module named 'azure.mgmt.resource.deployments'
```
I've packaged and added `azure-mgmt-resource-deployments`, not sure why it can't be found. Checked all the wrappers, its present there.
