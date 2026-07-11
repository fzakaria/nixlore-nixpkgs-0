From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lima: 2.1.4 (aarch64-darwin) Fails to Build on Tahoe 26.2
Date: Sat, 11 Jul 2026 18:06:52 +0000
Message-ID: <540426.c4948218317@nixpkgs.nixlore.dev>
In-Reply-To: <540426@nixpkgs.nixlore.dev>
References: <540426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540426#issuecomment-4948218317
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the future please make sure to follow the issue template, which is designed to help our volunteer maintainer team diagnose and resolve issues as efficiently as possible.

In particular, please rename this issue like so: `Build failure: lima` (or I often do something like `Build failure: lima (aarch64-darwin)` if it seems likely to be a darwin issue, as is the case here, since the majority of nixpkgs' contributors do not have access to a darwin machine, so hopefully helps save them a click).

Additionally, the issue template would have prompted you to include the important context that this failure is reproducible on hydra: <https://hydra.nixos.org/build/336935387>. This lets others know that it's not just a local configuration problem (a "you" problem). You can find this build by searching the relevant jobs on hydra, e.g. <https://hydra.nixos.org/job/nixpkgs/unstable/lima.aarch64-darwin/all>.

> It looks like that these may be related?

Agreed.

> Might be a sandboxing issue? I'm a little too stupid to debug that though.

Thankfully this is very easy to test, particularly if you're using flakes. Above you specify nixpkgs commit `a62e6edd6d5e1fa0329b8653c801147986f8d446`, we can try to reproduce the failure with:
```console
$ nix build github:nixos/nixpkgs/a62e6edd6d5e1fa0329b8653c801147986f8d446#lima
```
As expected, this fails with the same error message that you (and hydra) get.

To test for a sandbox issue, we'll turn off the sandbox for this specific build:
```console
$ nix build --option sandbox false github:nixos/nixpkgs/a62e6edd6d5e1fa0329b8653c801147986f8d446#lima
```
In this case that command instantly succeeds, which suggests that it's a cached build. Because the failure is in the `checkPhase`, which isn't re-executed on rebuilds, we'll need to re-run with the `--rebuild` flag:
```console
$ nix build --rebuild --option sandbox false github:nixos/nixpkgs/a62e6edd6d5e1fa0329b8653c801147986f8d446#lima
```
Sure enough that fails with the same error, proving that this is *not* a sandbox issue.
