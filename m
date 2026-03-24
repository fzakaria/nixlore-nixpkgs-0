From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: khard
Date: Tue, 24 Mar 2026 10:04:04 +0000
Message-ID: <502989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502989
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build github:nixos/nixpkgs/nixos-unstable#khard -L`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324245795#tabs-summary

### Relevant log output
```console
khard> Traceback
khard> =========
khard> 
khard>     Traceback (most recent call last):
khard>       File "/nix/store/4rkpcf7dbam7921pvpfvdwyz1305qy5s-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/cmd/build.py", line 432, in build_main
khard>         app.build(args.force_all, args.filenames)
khard>         ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
khard>       File "/nix/store/4rkpcf7dbam7921pvpfvdwyz1305qy5s-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/application.py", line 442, in build
khard>         self.builder.build_update()
khard>         ~~~~~~~~~~~~~~~~~~~~~~~~~^^
khard>       File "/nix/store/4rkpcf7dbam7921pvpfvdwyz1305qy5s-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/builders/__init__.py", line 378, in build_update
khard>         self.build(['__all__'], summary=to_build, method='update')
khard>         ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
khard>       File "/nix/store/4rkpcf7dbam7921pvpfvdwyz1305qy5s-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/builders/__init__.py", line 409, in build
khard>         updated_docnames = set(self.read())
khard>                                ~~~~~~~~~^^
khard>       File "/nix/store/4rkpcf7dbam7921pvpfvdwyz1305qy5s-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/builders/__init__.py", line 525, in read
khard>         self._read_serial(docnames)
khard>         ~~~~~~~~~~~~~~~~~^^^^^^^^^^
khard>       File "/nix/store/4rkpcf7dbam7921pvpfvdwyz1305qy5s-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/builders/__init__.py", line 590, in _read_serial
khard>         self.read_doc(docname)
khard>         ~~~~~~~~~~~~~^^^^^^^^^
khard>       File "/nix/store/4rkpcf7dbam7921pvpfvdwyz1305qy5s-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/builders/__init__.py", line 653, in read_doc
khard>         doctree = _parse_str_to_doctree(
khard>             content,
khard>         ...<6 lines>...
khard>             transforms=self._registry.get_transforms(),
khard>         )
khard>       File "/nix/store/4rkpcf7dbam7921pvpfvdwyz1305qy5s-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/util/docutils.py", line 902, in _parse_str_to_doctree
khard>         parser.parse(content, document)
khard>         ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
khard>       File "/nix/store/4rkpcf7dbam7921pvpfvdwyz1305qy5s-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/parsers.py", line 99, in parse
khard>         self.statemachine.run(inputlines, document, inliner=self.inliner)
khard>         ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
khard>       File "/nix/store/pmjzp87gfd5fpzsc51ikdrxgf59a0dli-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 182, in run
khard>         results = StateMachineWS.run(self, input_lines, input_offset,
khard>                                      input_source=document['source'])
khard>       File "/nix/store/pmjzp87gfd5fpzsc51ikdrxgf59a0dli-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/statemachine.py", line 234, in run
khard>         context, next_state, result = self.check_line(
khard>                                       ~~~~~~~~~~~~~~~^
khard>             context, state, transitions)
khard>             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
khard>       File "/nix/store/pmjzp87gfd5fpzsc51ikdrxgf59a0dli-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/statemachine.py", line 446, in check_line
khard>         return method(match, context, next_state)
khard>       File "/nix/store/pmjzp87gfd5fpzsc51ikdrxgf59a0dli-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 2487, in explicit_markup
khard>         nodelist, blank_finish = self.explicit_construct(match)
khard>                                  ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
khard>       File "/nix/store/pmjzp87gfd5fpzsc51ikdrxgf59a0dli-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 2499, in explicit_construct
khard>         return method(self, expmatch)
khard>       File "/nix/store/pmjzp87gfd5fpzsc51ikdrxgf59a0dli-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 2236, in directive
khard>         return self.run_directive(
khard>                ~~~~~~~~~~~~~~~~~~^
khard>             directive_class, match, type_name, option_presets)
khard>             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
khard>       File "/nix/store/pmjzp87gfd5fpzsc51ikdrxgf59a0dli-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 2286, in run_directive
khard>         result = directive_instance.run()
khard>       File "/nix/store/kpqqcvd5sspdi86yj39jfpk1ffsdglc9-python3.13-sphinx-argparse-0.5.2/lib/python3.13/site-packages/sphinxarg/ext.py", line 511, in run
khard>         with mock(self.config.autodoc_mock_imports):
khard>              ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
khard>     TypeError: 'module' object is not callable
khard> 
khard> 
khard> The full traceback has been saved in:
khard> /build/sphinx-err-rjeg_s_7.log
khard> 
khard> To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
khard> Please also report this if it was a user error, so that a better error message can be provided next time.
error: Cannot build '/nix/store/333idyzl8zpr3vlcai894b0xc502pq36-khard-0.20.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/2yydn0fp71bq9b4s88nh9sjq8l4dv988-khard-0.20.1-dist
         /nix/store/w4qcrf50h1cgkljp5m7zs8g94xzdarsy-khard-0.20.1
       Last 25 log lines:
       >       File "/nix/store/pmjzp87gfd5fpzsc51ikdrxgf59a0dli-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/statemachine.py", line 446, in check_line
       >         return method(match, context, next_state)
       >       File "/nix/store/pmjzp87gfd5fpzsc51ikdrxgf59a0dli-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 2487, in explicit_markup
       >         nodelist, blank_finish = self.explicit_construct(match)
       >                                  ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
       >       File "/nix/store/pmjzp87gfd5fpzsc51ikdrxgf59a0dli-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 2499, in explicit_construct
       >         return method(self, expmatch)
       >       File "/nix/store/pmjzp87gfd5fpzsc51ikdrxgf59a0dli-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 2236, in directive
       >         return self.run_directive(
       >                ~~~~~~~~~~~~~~~~~~^
       >             directive_class, match, type_name, option_presets)
       >             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >       File "/nix/store/pmjzp87gfd5fpzsc51ikdrxgf59a0dli-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 2286, in run_directive
       >         result = directive_instance.run()
       >       File "/nix/store/kpqqcvd5sspdi86yj39jfpk1ffsdglc9-python3.13-sphinx-argparse-0.5.2/lib/python3.13/site-packages/sphinxarg/ext.py", line 511, in run
       >         with mock(self.config.autodoc_mock_imports):
       >              ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     TypeError: 'module' object is not callable
       >
       >
       > The full traceback has been saved in:
       > /build/sphinx-err-rjeg_s_7.log
       >
       > To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
       > Please also report this if it was a user error, so that a better error message can be provided next time.
       For full logs, run:
         nix log /nix/store/333idyzl8zpr3vlcai894b0xc502pq36-khard-0.20.1.drv
```
### Additional context

See log: https://hydra.nixos.org/build/324245795/nixlog/2

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Notify maintainers

@matthiasbeyer

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502989
