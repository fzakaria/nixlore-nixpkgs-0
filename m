From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-multiapi-storage: fix import check
Date: Tue, 26 Aug 2025 10:02:37 +0000
Message-ID: <437062.c3223498405@nixpkgs.nixlore.dev>
In-Reply-To: <437062@nixpkgs.nixlore.dev>
References: <437062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437062#issuecomment-3223498405
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437062`
Commit: `0b1f71b5d57ddb2ac2987704fb68b070f3542c9b`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- azure-cli
- azure-cli.dist
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 4 packages built:

- python312Packages.azure-multiapi-storage
- python312Packages.azure-multiapi-storage.dist
- python313Packages.azure-multiapi-storage
- python313Packages.azure-multiapi-storage.dist

---

Error logs: `x86_64-linux`

azure-cli
<pre>    cmd.load_arguments()  # this loads the arguments via reflection
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 321, in load_arguments
    super().load_arguments()
    ~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/ai8v427i2jwj997k8v0sm72zaxc8grcr-python3.13-knack-0.12.0/lib/python3.13/site-packages/knack/commands.py", line 104, in load_arguments
    cmd_args = self.arguments_loader()
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 124, in arguments_loader
    op = self.get_op_handler(self.op_path)
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 54, in get_op_handler
    get_versioned_sdk_path(self.cli_ctx.cloud.profile, rt,
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                           operation_group=self.operation_group))
                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/profiles/_shared.py", line 503, in get_versioned_sdk_path
    api_version = getattr(api_version, operation_group)
  File "/nix/store/gpzgfhhihpwagccjrx31llgj46s5sgsj-python3.13-azure-cli-core-2.75.0/lib/python3.13/site-packages/azure/cli/core/profiles/_shared.py", line 301, in __getattr__
    raise AttributeError('Attribute {} does not exist.'.format(item))
AttributeError: Attribute managed_clusters does not exist.
To check existing issues, please visit: https://github.com/Azure/azure-cli/issues</pre>
