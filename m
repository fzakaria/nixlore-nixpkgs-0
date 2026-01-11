From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.syncplay: logs are buffered
Date: Sun, 11 Jan 2026 23:23:18 +0000
Message-ID: <479181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479181
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

No logs aside from `systemd[1]: Started Syncplay Service.` show up when checking the journal. When the service is stopped, the logs show up.

### Steps to reproduce

Upon starting the `syncplay` service, check `journalctl -f -u syncplay.service`. The last message is `systemd[1]: Started Syncplay Service.`

### Expected behaviour

Latest logs should contain `syncplay-start[*****]: Welcome to Syncplay server, ver. 1.7.3`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Hack that I used to fix it: `systemd.services.syncplay.environment.PYTHONUNBUFFERED = "1";`
Is this the correct fix? Or is there something we could do as a journal option?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`

### Notify maintainers

@Assistant 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479181
