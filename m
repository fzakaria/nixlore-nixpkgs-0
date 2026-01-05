From: "Noratrieb" <Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/speechd: fails to start with no config file found
Date: Mon, 05 Jan 2026 17:13:31 +0000
Message-ID: <477219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477219
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Since my latest update, `speech-dipatcher.service` fails to start because it can't find `/etc/speech-dispatcher/speechd.conf`.

~~This is probably due to #380361~~

### Steps to reproduce

I do not have speechd enabled manually, I do not know how it gets pulled in. My config is here:

https://github.com/Noratrieb/nixos/commit/8b0c135f547bc807dc4c6e5ee1cf758b382ec43e

I assume just not setting any config for speechd is sufficient. I'm using Niri instead of a full desktop environment, if that matters.

### Expected behaviour

Speechd starts successfully

### Screenshots

_No response_

### Relevant log output

```console
Jan 05 17:50:34 nixos systemd[4322]: Started Common interface to speech synthesizers.
Jan 05 17:50:34 nixos speech-dispatcher[5727]: [Mon Jan  5 17:50:34 2026 : 233857] speechd: Speech Dispatcher 0.12.1 starting
Jan 05 17:50:34 nixos speech-dispatcher[5727]: Error opening configuration file '/etc/speech-dispatcher/speechd.conf'
Jan 05 17:50:34 nixos speech-dispatcher[5727]: [Mon Jan  5 17:50:34 2026 : 233947] speechd: Can't open /etc/speech-dispatcher/speechd.conf
Jan 05 17:50:34 nixos systemd[4322]: speech-dispatcher.service: Main process exited, code=exited, status=1/FAILURE
Jan 05 17:50:34 nixos systemd[4322]: speech-dispatcher.service: Failed with result 'exit-code'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, 🏳️‍⚧️, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`

### Notify maintainers

The module doesn't have maintainers, but @berce @jtojnar as the package maintainers.

Also cc @linsui since I think your PR caused this

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477219
