From: "ppoum" <ppoum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli: unexpected keyword argument 'delegated_user_tid' when running `az storage container generate-sas`
Date: Mon, 20 Jul 2026 18:04:50 +0000
Message-ID: <543923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543923
X-GitHub-Login: ppoum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)
- Unstable (probably, did not validate)

### Describe the bug

When using `az`, the CLI sometimes returns an unexpected error: `TypeError: Session.request() got an unexpected keyword argument 'delegated_user_tid'`. Looking at the azure-cli repo, I was able to find azure/azure-cli#33187, which adds a `--user-delegation-tid` flag, *and* bumps some dependencies, notably `azure-storage-blob==12.29`.

Looking at nixpkgs for 26.05, `azure-storage-blob` is at 12.28.0. My guess is that part of the logic for the azure-cli PR has a hard dependency on azure-storage-blob >= 12.29, the version provided by nixpkgs is too old, and we end up with the runtime error.

I noticed the azure-cli `python-package.nix` file already overrides some python package versions, but only for `azure-mgmt-*`. Perhaps it would be as simple as also overriding the version for `azure-storage-blob` (and any other packages, if required)

### Steps to reproduce

Run `az storage container generate-sas --auth-mode login --as-user  --expiry "2026-07-20T17:48Z" --account-name "..." --name "..."`. I believe the issue stems from the `--as-user` flag but I'm not sure.

### Expected behaviour

The repro command should be executable without throwing an internal error.

### Relevant log output
```console
The command failed with an unexpected error. Here is the traceback:
Session.request() got an unexpected keyword argument 'delegated_user_tid'
Traceback (most recent call last):
  File "/nix/store/xwiavzay1vc986jjxkaaj57dbh3nf9hy-python3.13-knack-0.14.0/lib/python3.13/site-packages/knack/cli.py", line 233, in invoke
    cmd_result = self.invocation.execute(args)
  File "/nix/store/zywn5a9p03kd6cvgw6fs1991hcv51skh-python3.13-azure-cli-core-2.86.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 677, in execute
    raise ex
  File "/nix/store/zywn5a9p03kd6cvgw6fs1991hcv51skh-python3.13-azure-cli-core-2.86.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 820, in _run_jobs_serially
    results.append(self._run_job(expanded_arg, cmd_copy))
                   ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zywn5a9p03kd6cvgw6fs1991hcv51skh-python3.13-azure-cli-core-2.86.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 812, in _run_job
    return cmd_copy.exception_handler(ex)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^
  File "/nix/store/8f36h2f9r5hs72yi1hk6glim1ry5v72f-python3.13-azure-cli-2.86.0/lib/python3.13/site-packages/azure/cli/command_modules/storage/__init__.py", line 358, in new_handler
    first(ex)
    ~~~~~^^^^
  File "/nix/store/8f36h2f9r5hs72yi1hk6glim1ry5v72f-python3.13-azure-cli-2.86.0/lib/python3.13/site-packages/azure/cli/command_modules/storage/__init__.py", line 357, in new_handler
    raise ex
  File "/nix/store/zywn5a9p03kd6cvgw6fs1991hcv51skh-python3.13-azure-cli-core-2.86.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 789, in _run_job
    result = cmd_copy(params)
  File "/nix/store/zywn5a9p03kd6cvgw6fs1991hcv51skh-python3.13-azure-cli-core-2.86.0/lib/python3.13/site-packages/azure/cli/core/commands/__init__.py", line 335, in __call__
    return self.handler(*args, **kwargs)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/zywn5a9p03kd6cvgw6fs1991hcv51skh-python3.13-azure-cli-core-2.86.0/lib/python3.13/site-packages/azure/cli/core/commands/command_operation.py", line 120, in handler
    return op(**command_args)
  File "/nix/store/8f36h2f9r5hs72yi1hk6glim1ry5v72f-python3.13-azure-cli-2.86.0/lib/python3.13/site-packages/azure/cli/command_modules/storage/operations/blob.py", line 902, in generate_container_shared_access_signature
    user_delegation_key = client.get_user_delegation_key(
        get_datetime_from_string(start) if start else datetime.utcnow(), get_datetime_from_string(expiry),
        delegated_user_tid=user_delegation_tid)
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/tracing/decorator.py", line 119, in wrapper_use_tracer
    return func(*args, **kwargs)
  File "/nix/store/76asq7c6738v12ig1y2xhblw872d7h8i-python3.13-azure-storage-blob-12.28.0/lib/python3.13/site-packages/azure/storage/blob/_blob_service_client.py", line 252, in get_user_delegation_key
    user_delegation_key = self._client.service.get_user_delegation_key(key_info=key_info,
                                                                       timeout=timeout,
                                                                       **kwargs)  # type: ignore
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/tracing/decorator.py", line 119, in wrapper_use_tracer
    return func(*args, **kwargs)
  File "/nix/store/76asq7c6738v12ig1y2xhblw872d7h8i-python3.13-azure-storage-blob-12.28.0/lib/python3.13/site-packages/azure/storage/blob/_generated/operations/_service_operations.py", line 773, in get_user_delegation_key
    pipeline_response: PipelineResponse = self._client._pipeline.run(  # pylint: disable=protected-access
                                          ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        _request, stream=_stream, **kwargs
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/_base.py", line 242, in run
    return first_node.send(pipeline_request)
           ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/_base.py", line 98, in send
    response = self.next.send(request)
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/_base.py", line 98, in send
    response = self.next.send(request)
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/_base.py", line 98, in send
    response = self.next.send(request)
  [Previous line repeated 2 more times]
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/policies/_redirect.py", line 205, in send
    response = self.next.send(request)
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/_base.py", line 98, in send
    response = self.next.send(request)
  File "/nix/store/76asq7c6738v12ig1y2xhblw872d7h8i-python3.13-azure-storage-blob-12.28.0/lib/python3.13/site-packages/azure/storage/blob/_shared/policies.py", line 566, in send
    response = self.next.send(request)
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/_base.py", line 98, in send
    response = self.next.send(request)
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/_base.py", line 98, in send
    response = self.next.send(request)
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/policies/_authentication.py", line 161, in send
    response = self.next.send(request)
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/_base.py", line 98, in send
    response = self.next.send(request)
  File "/nix/store/76asq7c6738v12ig1y2xhblw872d7h8i-python3.13-azure-storage-blob-12.28.0/lib/python3.13/site-packages/azure/storage/blob/_shared/policies.py", line 309, in send
    response = self.next.send(request)
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/_base.py", line 98, in send
    response = self.next.send(request)
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/_base.py", line 98, in send
    response = self.next.send(request)
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/_base.py", line 130, in send
    self._sender.send(request.http_request, **request.context.options),
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gwqbakan9l74w4ghsv20pfj5lxsqkdkm-python3.13-azure-core-1.38.0/lib/python3.13/site-packages/azure/core/pipeline/transport/_requests_basic.py", line 375, in send
    response = self.session.request(  # type: ignore
        request.method,
    ...<9 lines>...
        **kwargs
    )
TypeError: Session.request() got an unexpected keyword argument 'delegated_user_tid'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-48-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/wk83m3bg1yy5hlcxznfsnvdqdg2shqxp-nixpkgs/nixpkgs`

### Notify maintainers

@katexochen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/543923
