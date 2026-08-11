From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cni-plugin-name
Date: Tue, 11 Aug 2026 07:52:36 +0000
Message-ID: <551380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551380
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build nixpkgs#cni-plugin-flannel`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/341455841

### Relevant log output
```console
$ curl https://hydra.nixos.org/build/341455841/reproduce | bash
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100   4236 100   4236   0      0   6883      0                              0
storing inputs and results in /tmp/build-341455841...
fetching Git input ‘nixpkgs’ from ‘https://github.com/nixos/nixpkgs.git’ (commit 279b4a8275f032c566576b3f181fa0f27197f588)...
Cloning into '/tmp/build-341455841/nixpkgs/source.tmp'...
remote: Enumerating objects: 8546451, done.
remote: Counting objects: 100% (636/636), done.
remote: Compressing objects: 100% (613/613), done.
remote: Total 8546451 (delta 132), reused 40 (delta 21), pack-reused 8545815 (from 1)
Receiving objects: 100% (8546451/8546451), 2.98 GiB | 22.51 MiB/s, done.
Resolving deltas: 100% (5934817/5934817), done.
Updating files: 100% (53777/53777), done.
From https://github.com/nixos/nixpkgs
 * branch                      279b4a8275f032c566576b3f181fa0f27197f588 -> FETCH_HEAD
Note: switching to '279b4a8275f032c566576b3f181fa0f27197f588'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

HEAD is now at 279b4a8275f0 python3Packages.beziers: fix pythonImportsCheck, use finalAttrs, tag (#550631)
running nix-build...
using the following invocation:
+ nix-build --arg nixpkgs '{ outPath = /tmp/build-341455841/nixpkgs/source; rev = "279b4a8275f032c566576b3f181fa0f27197f588"; shortRev = "279b4a8275f0"; revCount = 1050399; }' -I nixpkgs=/tmp/build-341455841/nixpkgs/source --arg stableBranch false --option extra-binary-caches https://hydra.nixos.org/ --option system x86_64-linux /tmp/build-341455841/nixpkgs/source/nixos/release-combined.nix -A nixpkgs.cni-plugin-flannel.x86_64-linux
warning: ignoring untrusted substituter 'https://hydra.nixos.org/', you are not a trusted user.
Run `man nix.conf` for more information on the `substituters` configuration option.
warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user
these 3 derivations will be built:
  /nix/store/a4avaz65d9yyg7dg9lbf5ykbh4fbq8l4-source.drv
  /nix/store/h26f83gp2vnskds2aqbrwjpv199kqbxs-cni-plugin-flannel-1.9.1-flannel3-go-modules.drv
  /nix/store/b47f3nj174ykg6rn5dr13j53y9ipls14-cni-plugin-flannel-1.9.1-flannel3.drv
building '/nix/store/a4avaz65d9yyg7dg9lbf5ykbh4fbq8l4-source.drv'...
structuredAttrs is enabled

trying https://github.com/flannel-io/cni-plugin/archive/v1.9.1-flannel3.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
100  31551 100  31551   0      0  50773      0                              0
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/a4avaz65d9yyg7dg9lbf5ykbh4fbq8l4-source.drv':
         specified: sha256-MPR8Nu+EZ/P+xSeEig6EmQVG0qaGt6g6/Fe3jIz1fqU=
            got:    sha256-lYn9qDmUn8g3nnD4wQqyzKjd/lPXqoER5nZuY0sVK0s=
error: Cannot build '/nix/store/b47f3nj174ykg6rn5dr13j53y9ipls14-cni-plugin-flannel-1.9.1-flannel3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fm0m515mkjd3rsa4ja8q6186fjzh5hbf-cni-plugin-flannel-1.9.1-flannel3
```
### Additional context

Probably a re-release of the source tarball: https://github.com/flannel-io/cni-plugin/archive/v1.9.1-flannel3.tar.gz

Updated in #549990.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.7, NixOS, 26.11 (Zokor), 26.11.20260809.279b4a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/fdg9rqpsa2dkcap3m4zmxbrqyk9rn0pq-source`

### Notify maintainers

Ping @abbe. o/

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551380
