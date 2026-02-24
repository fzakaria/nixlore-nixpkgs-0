From: "Embers-of-the-Fire" <Embers-of-the-Fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: khal
Date: Tue, 24 Feb 2026 13:00:10 +0000
Message-ID: <493652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493652
X-GitHub-Login: Embers-of-the-Fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Just run/install khal, like `nix run nixpkgs#khal`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Extension error (sphinxcontrib.newsfeed)!

Versions
========

* Platform:         linux; (Linux-6.18.4-x86_64-with-glibc2.42)
* Python version:   3.13.12 (CPython)
* Sphinx version:   9.1.0
* Docutils version: 0.22.4
* Jinja2 version:   3.1.6
* Pygments version: 2.19.2

Last Messages
=============


    writing output... [ 20%]
    license

    writing output... [ 22%]
    man

    writing output... [ 25%]
    news

Loaded Extensions
=================

* sphinx.ext.mathjax (9.1.0)
* alabaster (1.0.0)
* sphinxcontrib.applehelp (2.0.0)
* sphinxcontrib.devhelp (2.0.0)
* sphinxcontrib.htmlhelp (2.1.0)
* sphinxcontrib.serializinghtml (2.0.0)
* sphinxcontrib.qthelp (2.0.0)
* sphinx.ext.autodoc (9.1.0)
* sphinx.ext.intersphinx (9.1.0)
* sphinx.ext.todo (9.1.0)
* sphinxcontrib.newsfeed (unknown version)
* sphinxcontrib.jquery (4.1)
* sphinx_rtd_theme (unknown version)

Traceback
=========

    Traceback (most recent call last):
      File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/events.py", lin>
        results.append(listener.handler(self._app, *args))
                       ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
      File "/nix/store/07ifsy57h2yfb8vk1a5ib41b05qnikrf-python3.13-sphinxcontrib-newsfeed-0.1.4/lib/python3.13/site-packages/sphinx>
        rss_item_description = app.builder.render_partial(
                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~
                                        rss_item_description)['body']
                                        ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
    KeyError: 'body'

    The above exception was the direct cause of the following exception:

    Traceback (most recent call last):
      File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/cmd/build.py", >
        app.build(args.force_all, args.filenames)
        ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/application.py">
        self.builder.build_update()
        ~~~~~~~~~~~~~~~~~~~~~~~~~^^
      File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/builders/__init>
        self.build(
        ~~~~~~~~~~^
            to_build,
            ^^^^^^^^^
        ...<2 lines>...
            method='update',
            ^^^^^^^^^^^^^^^^
        )
        ^
      File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/builders/__init>
        self.write(docnames, updated_docnames, method)
        ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/builders/__init>
        self.write_documents(docnames)
        ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
      File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/builders/__init>
        self._write_serial(sorted_docnames)
        ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
      File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/builders/__init>
        _write_docname(docname, env=self.env, builder=self, tags=self.tags)
        ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/builders/__init>
        doctree = env.get_and_resolve_doctree(docname, builder=builder, tags=tags)
      File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/environment/__i>
        self.apply_post_transforms(doctree, docname)
        ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
      File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/environment/__i>
        self.events.emit('doctree-resolved', doctree, docname)
        ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/events.py", lin>
        raise ExtensionError(
        ...<3 lines>...
        ) from exc
    sphinx.errors.ExtensionError: Handler <function process_feed at 0x7fffe697e700> for event 'doctree-resolved' threw an exception>


The full traceback has been saved in:
/build/sphinx-err-xzxohvdb.log

To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.
```
### Additional context

By removing `sphinx` build phase the package succeed to build.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`

### Notify maintainers

@antonmosich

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493652
