From: "jungfred" <jungfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/glances: add option for password file
Date: Sat, 10 Oct 2026 15:40:43 +0000
Message-ID: <572524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572524
X-GitHub-Login: jungfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the proposed module

With the current module options it's not possible to declare the password as a secret with e.g. sops-secrets or agenix.
The option `services.glances.extraArgs` allows to either set the argument:

- `"--password <randomPW>"`
but this would be readable in the configuration and nix store.

or

- `"--config /path/to/glance/configuration"`
which includes the password but is an unencrypted file.

As a workaround i could put the entire glances configuration in an encrypted secret file and point it's location with argument `"--config /run/secrets/glances/config"` but that's not really convenient.

Would it be possible to create `services.glances.passwordFile ` which passes the password as command `"--password <randomPW>"`?
In this case the glances' configuration could live somewhere unencrypted and the (default) password would be passed on every startup.

I might miss something but this is just an idea.
Thanks all maintainers for their work!

### Additional context

_No response_

### Notify maintainers

@k0ral @MiniHarinn @claha

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572524
