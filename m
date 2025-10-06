From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mautrix-discord: registration tokens are not generated
Date: Mon, 06 Oct 2025 01:00:09 +0000
Message-ID: <448989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448989
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The registration tokens in `discord-registration.yaml` are not generated on my machine. I assume this might be related to `config_has_token` being wrongly set to `true` even though no token is present in  `config.yaml`. In my case the latter's `as_token` and `hs_token` values are still set to  "This value is generated when generating the registration" as are the respective values  in `discord-registration.yaml`.
manually running `mautrix-discord --generate-registration --config='${settingsFile}'  --registration='${registrationFile}'` fixes this.


### Steps to reproduce

enable the module with base settings

### Expected behaviour

registration tokens are generated

### Screenshots

_No response_

### Relevant log output

```console
Oct 06 02:54:22 nixos systemd[1]: Started Mautrix-Discord, a Matrix-Discord puppeting/relaybot bridge.
Oct 06 02:54:23 nixos mautrix-discord[70060]:   FTL Configuration error error="appservice.as_token not configured. Did you forget to generate the registration? "
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11.20250926.5361437`
```

### Notify maintainers

@Mistyttm 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448989
