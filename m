From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: 1.2.2 -> 2.0.1
Date: Sun, 09 Nov 2025 16:41:29 +0000
Message-ID: <460087.r3440127279@nixpkgs.nixlore.dev>
In-Reply-To: <460087@nixpkgs.nixlore.dev>
References: <460087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460087#pullrequestreview-3440127279
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested this version several times on NixOS, and it seems stable for me.
This is a major update, but the nixpkgs side doesn't seem to need special changes.

LGTM. However, since we are currently under a [merge restriction](https://github.com/NixOS/nixpkgs/issues/443568), I'm unsure if we can merge this major update right now.
Therefore, I'm just approving it for now.

---
```console
> gh pr checkout 460087 --repo 'NixOS/nixpkgs'
> nix-build --attr pkgs.lima.passthru.tests
these 11 derivations will be built:
...
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 2.0.1 in the output of the command /nix/store/qvvr12pvvi15wimmrl6di11rr3jnldch-lima-2.0.1/bin/limactl --version
limactl version 2.0.1
Finished versionCheckPhase
WARN[0000] unable to determine host timezone, falling back to default value
INFO[0000] "templates/default.yaml": OK
building '/nix/store/pswgxwwwavb6j4m25p9nppc5q3ji91vw-actual.drv'...
WARN[0000] unable to determine host timezone, falling back to default value
WARN[0000] unable to determine host timezone, falling back to default value
building '/nix/store/v7igzssv96d0crn07d9lyzz5xdqkpmpb-equal-contents-limactl-also-detects-additional-guest-agents-if-specified.drv'...
Checking:
limactl also detects additional guest agents if specified
expected /nix/store/9jw8l35ya5k9f1l56qryh9d3rxvhbjsb-expected and actual /nix/store/0i4w01c4szhan6rylgydijggwrrllwn2-actual match.
OK
/nix/store/yjw0frrnhbxpln4nxp5vi5gzzlxxjg9l-equal-contents-limactl-also-detects-additional-guest-agents-if-specified
/nix/store/lhphmdh2g3xj5siqpzk89g629cqfq744-equal-contents-limactl-only-detects-host-s-architecture-guest-agent-by-default
```
Colima does not raise warnings which reported in https://github.com/NixOS/nixpkgs/pull/423273.
(As far as I see, this `FATA` is acceptable in this phase.)
```console
> nix run .#colima -- start
INFO[0000] starting colima
INFO[0000] runtime: docker
FATA[0000] dependency check failed for docker: docker not found, run 'brew install docker' to install
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460087`
Commit: `62955813dcaf4a8456d0d050c1d92d132c608485`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- colima
- lima
- lima-additional-guestagents

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- colima
- lima
- lima-additional-guestagents

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- colima
- lima
- lima-additional-guestagents

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- colima
- lima
- lima-additional-guestagents

Reviewed-by: kachick <kachick@users.noreply.github.com>
