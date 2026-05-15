From: "NeilDarach" <NeilDarach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Asterisk: dialplan function strftime cannot find timezone file on a nixos host
Date: Fri, 15 May 2026 16:29:09 +0000
Message-ID: <520545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520545
X-GitHub-Login: NeilDarach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Asterisk looks for /usr/share/zoneinfo to get timezone information.  The nixos location is /etc/zoneinfo.
Calling
  `STRFTIME(1778860135,"Europe/London","%H%Z")`
will return "15GMT" rather than "16BST"
Calling with an empty time zone correctly uses the host's settings.



### Steps to reproduce

Add a new extension into /etc/asterisk/extensions.conf:
    `exten => 125,1,NoOp(${STRFTIME(1778860135,Europe/London,"%H%Z")})`

Dial the extension

Check /var/log/asterisk/messages.  See something similar to 
    `May 15 17:15:06] VERBOSE[488127][C-00000001] pbx.c: Executing [125@from-internal:1] NoOp("PJSIP/neil-00000000", ""15GMT"") in new stack`

### Expected behaviour

Logged output should be 
    `May 15 17:15:06] VERBOSE[488127][C-00000001] pbx.c: Executing [125@from-internal:1] NoOp("PJSIP/neil-00000000", ""16BST"") in new stack`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

main/stdtime/tzfile.h seems to be the location.
Adding 
    `substituteInPlace main/stdtime/tzfile.h --replace "/usr/share/zoneinfo" "/etc/zoneinfo"`
to a copy of the package definition fixes the immediate issue

### System metadata

❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.20260316.48652e9`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `not found`

### Notify maintainers

@auntie
@DerTim1
@yorickvp

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520545
