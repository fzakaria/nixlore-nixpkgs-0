From: "salemmoustafa" <salemmoustafa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: khal
Date: Sat, 28 Feb 2026 13:05:35 +0000
Message-ID: <495195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495195
X-GitHub-Login: salemmoustafa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build nixpkgs#khal

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/323035212

### Relevant log output
```console
Extension error (sphinxcontrib.newsfeed)!

Traceback (most recent call last):
  File "/nix/store/pcj7wxdrljmjjqjqv84hpiqiclb9q1pj-python3.13-sphinx-9.1.0/lib/python3.13/site-packages/sphinx/events.py", line 441, in emit
    results.append(listener.handler(self._app, *args))
  File "/nix/store/07ifsy57h2yfb8vk1a5ib41b05qnikrf-python3.13-sphinxcontrib-newsfeed-0.1.4/lib/python3.13/site-packages/sphinxcontrib/newsfeed.py", line 268, in process_feed
    rss_item_description = app.builder.render_partial(
                                    rss_item_description)['body']
KeyError: 'body'

The above exception was the direct cause of the following exception:

sphinx.errors.ExtensionError: Handler <function process_feed at 0x7fffe697e700> for event 'doctree-resolved' threw an exception (exception: 'body')
```
### Additional context

sphinxcontrib-newsfeed 0.1.4 is incompatible with Sphinx 9.1.0.
render_partial() no longer returns a dict with a 'body' key.
Workaround: sed -i "/newsfeed/d" doc/source/conf.py

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05pre953160.2fc6539b481e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/74lrn4968lcj1hhf53lp08wai0dbjamx-nixos/nixos`

### Notify maintainers

@gebner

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495195
