From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-mgmt-resource-{deployments,deploymentscripts,deploymentstacks,templatespecs}: incorrect pythonNamespaces deletes leaf module `__init__.py`
Date: Fri, 13 Feb 2026 07:36:10 +0000
Message-ID: <490035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490035
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The `azure-mgmt-resource-deployments`, `azure-mgmt-resource-deploymentscripts`, `azure-mgmt-resource-deploymentstacks`, and `azure-mgmt-resource-templatespecs` packages each set `pythonNamespaces` to their own leaf module path:
```nix
# azure-mgmt-resource-deployments/default.nix
pythonNamespaces = [ "azure.mgmt.resource.deployments" ];
```
The `pythonNamespacesHook` removes `__init__.py` at **every level** of the namespace path. For `"azure.mgmt.resource.deployments"`, it removes:

1. `azure/__init__.py` — correct (namespace package)
2. `azure/mgmt/__init__.py` — correct (namespace package)
3. `azure/mgmt/resource/__init__.py` — correct (namespace package)
4. `azure/mgmt/resource/deployments/__init__.py` — **incorrect** (leaf module with real content)

The `__init__.py` at level 4 is **not** a namespace marker. It contains actual module code such as:
```python
from ._deployments_mgmt_client import DeploymentsMgmtClient
__all__ = ['DeploymentsMgmtClient']
```
Deleting it turns the leaf package into an implicit namespace package, which breaks imports at runtime.

This is the same class of bug as #167177 (azure-keyvault).

### Steps to reproduce

1. Enter a shell with `azure-cli` from nixos-25.11:
   ```
   nix shell nixpkgs/nixos-25.11#azure-cli
   ```
2. Log in to Azure:
   ```
   az login
   ```
3. Run a deployment command that uses the affected modules:
   ```
   az deployment sub what-if \
     --location japaneast \
     --template-file main.bicep \
     --parameters parameters.bicepparam
   ```
4. Observe the error:
   ```
   'NoneType' object has no attribute '__name__'
   ```
Alternatively, you can verify the missing `__init__.py` directly:
```
nix build nixpkgs/nixos-25.11#python3Packages.azure-mgmt-resource-deployments
find result/ -path '*/azure/mgmt/resource/deployments/__init__.py'
# No output — the file has been deleted by pythonNamespacesHook
```
### Expected behaviour

`az deployment sub what-if` (and other commands using `azure.mgmt.resource.deployments`, `.deploymentscripts`, `.deploymentstacks`, `.templatespecs`) should work without errors.

### Screenshots

_No response_

### Relevant log output
```console
$ az deployment sub what-if --location japaneast --template-file main.bicep --parameters parameters.deve.bicepparam
The command failed with an unexpected error. Here is the traceback:
'NoneType' object has no attribute '__name__'
```
### Additional context

## Root cause

The `pythonNamespaces` for each sub-package incorrectly includes the leaf module itself:

| Package | Current (incorrect) | Correct |
|---|---|---|
| `azure-mgmt-resource-deployments` | `["azure.mgmt.resource.deployments"]` | `["azure.mgmt" "azure.mgmt.resource"]` |
| `azure-mgmt-resource-deploymentscripts` | `["azure.mgmt.resource.deploymentscripts"]` | `["azure.mgmt" "azure.mgmt.resource"]` |
| `azure-mgmt-resource-deploymentstacks` | `["azure.mgmt.resource.deploymentstacks"]` | `["azure.mgmt" "azure.mgmt.resource"]` |
| `azure-mgmt-resource-templatespecs` | `["azure.mgmt.resource.templatespecs"]` | `["azure.mgmt" "azure.mgmt.resource"]` |

For comparison, the parent `azure-mgmt-resource` package correctly sets `pythonNamespaces = ["azure.mgmt"]` — only its ancestor namespace, not itself.

## Suggested fix

Change `pythonNamespaces` in each sub-package to list only the ancestor namespace packages, not the leaf module:
```nix
# Before (incorrect)
pythonNamespaces = [ "azure.mgmt.resource.deployments" ];

# After (correct)
pythonNamespaces = [ "azure.mgmt" "azure.mgmt.resource" ];
```
## Current workaround

We are working around this with an overlay that restores the deleted `__init__.py` files and patches the azure-cli wrapper:
```nix
overlays = [
  (_final: prev: {
    azure-cli = prev.azure-cli.overrideAttrs (old: {
      postFixup = old.postFixup + ''
        fix_dir="$out/lib/az-resource-fix"

        # Get azure-mgmt-resource-all path from the wrapper
        resource_all=$(tr "'" '\n' < "$out/bin/.az-wrapped" \
          | grep azure-mgmt-resource-all | head -1)

        if [ -z "$resource_all" ]; then
          echo "ERROR: azure-mgmt-resource-all path not found" >&2
          exit 1
        elif [ -f "$resource_all/azure/mgmt/resource/deployments/__init__.py" ]; then
          echo "ERROR: pythonNamespaces bug is fixed upstream; remove this overlay" >&2
          exit 1
        else
          # Restore __init__.py for each affected sub-package
          for pkg_spec in \
            "deployments _deployments_mgmt_client DeploymentsMgmtClient" \
            "deploymentscripts _deployment_scripts_client DeploymentScriptsClient" \
            "deploymentstacks _deployment_stacks_client DeploymentStacksClient" \
            "templatespecs _template_specs_client TemplateSpecsClient"; do

            set -- $pkg_spec
            pkg=$1; mod=$2; cls=$3
            orig="$resource_all/azure/mgmt/resource/$pkg"

            mkdir -p "$fix_dir/azure/mgmt/resource/$pkg"
            cat > "$fix_dir/azure/mgmt/resource/$pkg/__init__.py" << INITEOF
        import os as _os
        __path__ = [_os.path.dirname(_os.path.abspath(__file__)), '$orig']
        from .$mod import $cls
        __all__ = ['$cls']
        try:
            from ._patch import patch_sdk
            patch_sdk()
        except ImportError:
            pass
        INITEOF
          done

          # Inject fix directory via .pth file
          cat > "$fix_dir/az-resource-fix.pth" << PTHEOF
        import azure.mgmt.resource; azure.mgmt.resource.__path__.insert(0, '$fix_dir/azure/mgmt/resource')
        PTHEOF

          # Add fix directory to the wrapper's addsitedir list
          grep -q '], site._init_pathinfo())' "$out/bin/.az-wrapped" \
            || { echo "ERROR: addsitedir pattern not found" >&2; exit 1; }
          sed -i "s|], site._init_pathinfo())|,'$fix_dir'], site._init_pathinfo())|" \
            "$out/bin/.az-wrapped"

          # Replace os.execl with runpy.run_module to preserve .pth patches
          grep -q 'os.execl' "$out/bin/.az-wrapped" \
            || { echo "ERROR: os.execl pattern not found" >&2; exit 1; }
          sed -i "s|os.execl(sys.executable, sys.executable, '-m', 'azure.cli', \*sys.argv\[1:\])|import runpy; runpy.run_module('azure.cli', run_name='__main__', alter_sys=True)|" \
            "$out/bin/.az-wrapped"
          grep -q 'runpy.run_module' "$out/bin/.az-wrapped" \
            || { echo "ERROR: os.execl replacement failed" >&2; exit 1; }
        fi
      '';
    });
  })
];
```
## Related issues

- #167177 — same class of bug affecting `azure-keyvault`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11.20260209.2db38e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xjfwvxs11yk0czdflmrn1adws3fzx4a1-source`

### Notify maintainers

@katexochen @olcai @maxwilson

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490035
