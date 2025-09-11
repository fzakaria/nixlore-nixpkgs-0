From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kimai: missing files
Date: Thu, 11 Sep 2025 21:53:45 +0000
Message-ID: <442208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442208
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Kimai fails to load some pages properly because of missing files, in particular `bundles/tabler/tabler.css`.

### Steps to reproduce

The default setup is enough to trigger the issue: deploy this module
```nix
{
services.kimai.sites."kimai.example.com" = {};
}
```
Then go to the reset password screen.

The error can be replicated by adding
```python
machine.succeed("curl -v --location --fail http://localhost/bundles/tabler/tabler.css?23300")
```
to the test script

### Expected behaviour

The pages should be able to load all the needed assets

### Screenshots

https://github.com/user-attachments/assets/58ef86f7-c554-4ecd-8455-aef1f3413b45

https://github.com/user-attachments/assets/7ec8ca4b-d670-4263-8d0d-61a5ccaefe68

### Relevant log output
```console
No error from kimai even when configured to log verbose. No error from init script.
```
### Additional context

I have bisected the issue down to commit 80bb9aec247b87f9947f9ce0c6727c7632c3a978 which switches kimai to `buildComposerProject2`.
I have tested the same package with the old `buildComposerProject` and it works, the switch to the new function seems to make `result/share/php/kimai/public/bundles/tabler` disapper.

### System metadata

Tested on nixpkgs unstable, release 25.05 , built for aarch64 and x86_64.

### Notify maintainers

@piotrkwiecinski @peat-psuwit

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442208
