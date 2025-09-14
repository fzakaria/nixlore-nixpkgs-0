From: "apoelstra" <apoelstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rss2email: unit test failures preventing build
Date: Sun, 14 Sep 2025 00:02:26 +0000
Message-ID: <442776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442776
X-GitHub-Login: apoelstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I cannot add `rss2email` to my system packages for the last couple weeks at least in unstable.

I get output like
```
Running phase: unittestCheckPhase
@nix { "action": "setPhase", "phase": "unittestCheckPhase" }
Executing unittestCheckPhase
unittest flags: -s test
/nix/store/h06d01fsf9i70a5a1hv6v1c90bxjdzjd-python3.13-feedparser-6.0.11/lib/python3.13/site-packages/feedparser/html.py:152: DeprecationWarning: 'count' is passed as positional argument
  data = re.sub(r'<!((?!DOCTYPE|--|\[))', r'&lt;!\1', data, re.IGNORECASE)
..................EE............../nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=285) is multi-threaded, use of fork() may le>
  self.pid = os.fork()
........
======================================================================
ERROR: test_email_data/tails/1.config (test.TestEmails.test_email_data/tails/1.config)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/rss2email-3.14/test/test.py", line 62, in fn
    self.run_single_test(config_path=test_path)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/rss2email-3.14/test/test.py", line 154, in run_single_test
    raise ValueError(
    ...<2 lines>...
            '\n'.join(diff_lines)))
ValueError: error processing data/tails/1.config
--- expected
+++ generated
@@ -362,48 +362,48 @@
<snip>
```
where I snipped the rest of the diff, which is very large but seems to show some sort of whitespace change somewhere (one instance is a giant base64 blob which has been linebroken differently).

### Steps to reproduce

Update your channel to a recent unstable (for example, nixpkgs=https://releases.nixos.org/nixos/unstable/nixos-25.11pre854036.d7600c775f87/nixexprs.tar.xz ); add  `rss2email` to your `environment.systemPackages`, then do `nixos-rebuild switch`

### Expected behaviour

Derivation should build.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.11 (Xantusia), 25.11pre846535.20075955deac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.11pre816272.9e83b64f727c, nixos-hardware"`
 - channels(apoelstra): `"unstable"`
 - nixpkgs: `/nix/store/9kvgspfl4xfkzpnsyb26y112wl7wky83-nixos-25.11pre816272.9e83b64f727c/nixos`

(The nixpkgs shown is not the one that is broken, since I can't switch to the broken one.)

### Notify maintainers

@Ekleog

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442776
