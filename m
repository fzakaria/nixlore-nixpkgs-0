From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: NixOS (master)
Date: Sat, 08 Aug 2026 15:13:10 +0000
Message-ID: <550512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550512
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- nixpkgs/master

### Steps to reproduce

nixos-rebuild from nixpkgs/master

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/7ql6xdfginjs7fx4f2z22yjwwn8kld6s-nixos-configuration-reference-manpage.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/vw2anzda2p6zwn93whayg0r9vax2gan4-nixos-configuration-reference-manpage
       Last 25 log lines:
       >     return self.rules[token.type](tokens[i], tokens, i)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/md.py", line 265, in table_open
       >     raise RuntimeError("md token not supported", token)
       > RuntimeError: ('md token not supported', Token(type='table_open', tag='table', nesting=1, attrs={}, map=[13, 17], level=0, children=None, content='', markup='', info='', meta={}, block=True, hidden=False))
       >
       > The above exception was the direct cause of the following exception:
       >
       > Traceback (most recent call last):
       >   File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/multiprocessing/pool.py", line 125, in worker
       >     result = (True, func(*args, **kwds))
       >                     ~~~~^^^^^^^^^^^^^^^
       >   File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/multiprocessing/pool.py", line 48, in mapstar
       >     return list(map(*args))
       >   File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/parallel.py", line 36, in _map_worker_step
       >     return _map_worker_fn(state[0], arg)
       >   File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 165, in _parallel_render_step
       >     return s._render_option(*a)
       >            ~~~~~~~~~~~~~~~~^^^^
       >   File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 220, in _render_option
       >     result = super()._render_option(name, option)
       >   File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 161, in _render_option
       >     raise Exception(f"Failed to render option {name}") from e
       > Exception: Failed to render option services.seerr.stateRevision
       > """
       For full logs, run:
         nix log /nix/store/7ql6xdfginjs7fx4f2z22yjwwn8kld6s-nixos-configuration-reference-manpage.drv
```
### Additional context

❯ nix log /nix/store/7ql6xdfginjs7fx4f2z22yjwwn8kld6s-nixos-configuration-reference-manpage.drv
multiprocessing.pool.RemoteTraceback:
"""
Traceback (most recent call last):
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 159, in _render_option
    return RenderedOption(option['loc'], self._convert_one(option))
                                         ~~~~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 122, in _convert_one
    blocks.append(self._render_description(desc))
                  ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 109, in _render_description
    return [ self._render(desc) ] if desc else []
             ~~~~~~~~~~~~^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/md.py", line 689, in _render
    return self._renderer.render(tokens)
           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/manpage.py", line 127, in render
    return super().render(tokens)
           ~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/md.py", line 150, in render
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
           ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/manpage.py", line 98, in _join_block
    return "\n".join([ l for l in ls if len(l) ])
                                  ^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/md.py", line 150, in <lambda>
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
                                            ~~~~~~^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/md.py", line 147, in do_one
    return self.rules[token.type](tokens[i], tokens, i)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/md.py", line 265, in table_open
    raise RuntimeError("md token not supported", token)
RuntimeError: ('md token not supported', Token(type='table_open', tag='table', nesting=1, attrs={}, map=[13, 17], level=0, children=None, content='', markup='', info='', meta={}, block=True, hidden=False))

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/multiprocessing/pool.py", line 125, in worker
    result = (True, func(*args, **kwds))
                    ~~~~^^^^^^^^^^^^^^^
  File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/multiprocessing/pool.py", line 48, in mapstar
    return list(map(*args))
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/parallel.py", line 36, in _map_worker_step
    return _map_worker_fn(state[0], arg)
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 165, in _parallel_render_step
    return s._render_option(*a)
           ~~~~~~~~~~~~~~~~^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 220, in _render_option
    result = super()._render_option(name, option)
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 161, in _render_option
    raise Exception(f"Failed to render option {name}") from e
Exception: Failed to render option services.seerr.stateRevision
"""

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/__init__.py", line 47, in main
    options.run_cli(args)
    ~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 613, in run_cli
    _run_cli_manpage(args)
    ~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 578, in _run_cli_manpage
    md.add_options(json.load(f))
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 227, in add_options
    return super().add_options(options)
           ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 168, in add_options
    mapped = parallel.map(self._parallel_render_step, options.items(), 100,
                          self._parallel_render_init_worker, self._parallel_render_prepare())
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/parallel.py", line 58, in map
    return list(p.imap(_map_worker_step, d, chunk_size))
  File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/multiprocessing/pool.py", line 423, in <genexpr>
    return (item for chunk in result for item in chunk)
                              ^^^^^^
  File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/multiprocessing/pool.py", line 873, in next
    raise value
Exception: Failed to render option services.seerr.stateRevision
error:
        Failed to render option services.seerr.stateRevision

caused by:

"""
Traceback (most recent call last):
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 159, in _render_option
    return RenderedOption(option['loc'], self._convert_one(option))
                                         ~~~~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 122, in _convert_one
    blocks.append(self._render_description(desc))
                  ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 109, in _render_description
    return [ self._render(desc) ] if desc else []
             ~~~~~~~~~~~~^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/md.py", line 689, in _render
    return self._renderer.render(tokens)
           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/manpage.py", line 127, in render
    return super().render(tokens)
           ~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/md.py", line 150, in render
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
           ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/manpage.py", line 98, in _join_block
    return "\n".join([ l for l in ls if len(l) ])
                                  ^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/md.py", line 150, in <lambda>
    return self._join_block(map(lambda arg: do_one(*arg), enumerate(tokens)))
                                            ~~~~~~^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/md.py", line 147, in do_one
    return self.rules[token.type](tokens[i], tokens, i)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/md.py", line 265, in table_open
    raise RuntimeError("md token not supported", token)
RuntimeError: ('md token not supported', Token(type='table_open', tag='table', nesting=1, attrs={}, map=[13, 17], level=0, children=None, content='', markup='', info='', meta={}, block=True, hidden=False))

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/multiprocessing/pool.py", line 125, in worker
    result = (True, func(*args, **kwds))
                    ~~~~^^^^^^^^^^^^^^^
  File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/multiprocessing/pool.py", line 48, in mapstar
    return list(map(*args))
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/parallel.py", line 36, in _map_worker_step
    return _map_worker_fn(state[0], arg)
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 165, in _parallel_render_step
    return s._render_option(*a)
           ~~~~~~~~~~~~~~~~^^^^
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 220, in _render_option
    result = super()._render_option(name, option)
  File "/nix/store/dx6l9q8x37pd0znp0z2p5j1jws0sqs8c-nixos-render-docs-0.0/lib/python3.14/site-packages/nixos_render_docs/options.py", line 161, in _render_option
    raise Exception(f"Failed to render option {name}") from e
Exception: Failed to render option services.seerr.stateRevision
"""

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.6, NixOS, 26.11 (Zokor), 26.11.20260806.b5a1961`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/sbvclma19qvq1nayx28wrd5cw9d7s9qy-source`

### Notify maintainers

IDK who to call with this issue =)
@vcunat @K900
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550512
