From: "bivsk" <bivsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flood-for-transmission: config file doesn't exist
Date: Sat, 04 Oct 2025 15:12:32 +0000
Message-ID: <448559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448559
X-GitHub-Login: bivsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Attempting to configure flood via the web-ui fails.
```
transmission-daemon[5032]: [2025-10-03 21:48:01.963] ERR utils.cc:105 Couldn't read '/nix/store/483hjv0l29xb0d4icm2vg6g2pghazxzn-flood-for-transmission-2025-07-19T10-51-22/config.json': No such file or directory (2) (utils.cc:105)
```
```
ls -l /nix/store/483hjv0l29xb0d4icm2vg6g2pghazxzn-flood-for-transmission-2025-07-19T10-51-22/config*
.r--r--r-- 897 root 31 Dec  1969 /nix/store/483hjv0l29xb0d4icm2vg6g2pghazxzn-flood-for-transmission-2025-07-19T10-51-22/config.json.defaults
```
Upstream recommends copying the above `config.json.defaults` file to `config.json`, but I still think we'd have to deal with the issue of having it reside within the nix store.  Not entirely sure what the best solution here is.

### Steps to reproduce

Attempt changing a default value within the web-ui's settings panel.  Hitting save does nothing.

### Expected behaviour

Changes to configuration should take effect and persist

### Screenshots

https://github.com/user-attachments/assets/16410e96-5e02-4efc-927e-e537fb4f50bc

### Relevant log output
```console
transmission-daemon[5032]: [2025-10-03 21:48:01.963] ERR utils.cc:105 Couldn't read '/nix/store/483hjv0l29xb0d4icm2vg6g2pghazxzn-flood-for-transmission-2025-07-19T10-51-22/config.json': No such file or directory (2) (utils.cc:105)
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.2) 2.31.1`
 - nixpkgs: `/nix/store/lsdw9m87nam4syiycx607yjf1b8v9zir-source`

### Notify maintainers

@al3xtjames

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
GitHub: https://github.com/NixOS/nixpkgs/issues/448559
