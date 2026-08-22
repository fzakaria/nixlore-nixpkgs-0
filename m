From: "hunterwilkins2" <hunterwilkins2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tea: *gitea.HTTPSign is not ssh.AlgorithmSigner
Date: Sat, 22 Aug 2026 16:17:48 +0000
Message-ID: <555438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555438
X-GitHub-Login: hunterwilkins2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When I run any command like `tea repo list` or `tea issue create`, I get an panic from Go `panic: interface conversion: *gitea.HTTPSign is not ssh.AlgorithmSigner: missing method SignWithAlgorithm`. I have added a valid login and ensured the gitea url and host is correct. 

I initially installed tea v0.11.0 with NixOS 25.11 and saw the same error. I upgraded to NixOS 26.05 hoping this would fix the issue when tea was upgraded to v0.14.0 but I still see it. I have also built tea with nixpkgs directly with ` nix-build -A tea` and I still see the same error. 

`tea --version`
Version: 0.14.0	golang: 1.26.6	built with: nixpkgs	go-sdk: 0.23.2

I cloned the tea repository and built from source and the CLI works correctly. 

`./tea --version`
Version: 0.15.1+5-gee53191	golang: 1.26.5	go-sdk: v1.2.0

```
~/projects/tea > ./tea issue c --repo Snapdragon/dotfiles --title "test issue"
#1 test issue (open)
@hunter created 2026-08-22 12:16
https://gitea.hunterwilkins.dev/Snapdragon/dotfiles/issues/1
~/projects/tea > tea issue c --repo Snapdragon/dotfiles --title "test issue"
panic: interface conversion: *gitea.HTTPSign is not ssh.AlgorithmSigner: missing method SignWithAlgorithm

goroutine 1 [running]:
github.com/42wim/httpsig.(*rsaAlgorithm).Sign(0x33a962407590, {0x13bcfe0, 0x1dc1120}, {0x0?, 0x0?}, {0x33a962281780, 0x79, 0x80})
	github.com/42wim/httpsig@v1.2.4/algorithms.go:214 +0x399
github.com/42wim/httpsig.(*asymmSigner).signSignature(0x33a961c983f0, {0x0, 0x0}, {0x33a962281700?, 0x33a96238e900?})
	github.com/42wim/httpsig@v1.2.4/signing.go:166 +0x72
github.com/42wim/httpsig.(*asymmSigner).SignRequest(0x33a961c983f0, {0x0, 0x0}, {0x33a961ecb540, 0x32}, 0x33a961a94280, {0x0?, 0x179ee90705b74d03?, 0xa4179c466c2c49?})
	github.com/42wim/httpsig@v1.2.4/signing.go:138 +0xbd
github.com/42wim/httpsig.(*asymmSSHSigner).SignRequest(0x13c1210?, {0x33a961ecb540?, 0x33a961c52108?}, 0x1105b04?, {0x0?, 0x33a962407560?, 0x3?})
	github.com/42wim/httpsig@v1.2.4/signing.go:189 +0x36
code.gitea.io/sdk/gitea.(*Client).SignRequest(0x33a961e39d40, 0x33a961a94280)
	code.gitea.io/sdk/gitea@v0.24.1/httpsign.go:208 +0x769
code.gitea.io/sdk/gitea.(*Client).doRequest(0x33a961e39d40, {0x10fd159, 0x3}, {0x33a9624d1a70, 0x30}, 0x0, {0x0?, 0x0?})
	code.gitea.io/sdk/gitea@v0.24.1/client.go:375 +0x975
code.gitea.io/sdk/gitea.(*Client).getResponse(0x33a961fed110?, {0x10fd159?, 0x30?}, {0x33a9624d1a70?, 0x3?}, 0x3?, {0x0?, 0x0?})
	code.gitea.io/sdk/gitea@v0.24.1/client.go:470 +0x6c
code.gitea.io/sdk/gitea.(*Client).getParsedResponse(0x33a96238ee10?, {0x10fd159?, 0x3?}, {0x33a9624d1a70?, 0x33a96238ee08?}, 0x200a96238ee08?, {0x0?, 0x0?}, {0xf48fc0, 0x33a961c52138})
	code.gitea.io/sdk/gitea@v0.24.1/client.go:496 +0x30
code.gitea.io/sdk/gitea.(*Client).ListRepoLabels(0x33a961e39d40, {0x7ffff970094e, 0xa}, {0x7ffff9700959, 0x8}, {{0x0, 0x0}})
	code.gitea.io/sdk/gitea@v0.24.1/repo_label.go:39 +0x225
code.gitea.io/tea/modules/task.ResolveLabelNames(0x33a961e39d40, {0x7ffff970094e, 0xa}, {0x7ffff9700959, 0x8}, {0x33a961f92460, 0x1, 0x426e34?})
	code.gitea.io/tea/modules/task/labels.go:16 +0xa5
code.gitea.io/tea/cmd/flags.GetIssuePRCreateFlags(0x33a961c758f0)
	code.gitea.io/tea/cmd/flags/issue_pr.go:157 +0x36e
code.gitea.io/tea/cmd/issues.runIssuesCreate({0x1d909a0?, 0x13c2cc8?}, 0x33a961c7eae0?)
	code.gitea.io/tea/cmd/issues/create.go:45 +0x112
github.com/urfave/cli/v3.(*Command).run(0x1d909a0, {0x13c2cc8, 0x33a961c7eae0}, {0x33a961aa8370, 0x5, 0x5})
	github.com/urfave/cli/v3@v3.8.0/command_run.go:364 +0x2f19
github.com/urfave/cli/v3.(*Command).run(0x1d8c020, {0x13c2cc8, 0x33a961c7e990}, {0x33a961da18c0, 0x6, 0x6})
	github.com/urfave/cli/v3@v3.8.0/command_run.go:298 +0x2745
github.com/urfave/cli/v3.(*Command).run(0x33a961efd348, {0x13c2cc8, 0x33a961f865a0}, {0x33a961ecdb00, 0x7, 0x8})
	github.com/urfave/cli/v3@v3.8.0/command_run.go:298 +0x2745
github.com/urfave/cli/v3.(*Command).Run(...)
	github.com/urfave/cli/v3@v3.8.0/command_run.go:93
main.main()
	code.gitea.io/tea/main.go:21 +0x34f
```


### Steps to reproduce

1. Add valid login with `tea login add`
2. Run tea command I.e. `tea repo list`

### Expected behaviour

tea should authenticate and run the command successfully. 

### Screenshots

_No response_

### Relevant log output

```console
panic: interface conversion: *gitea.HTTPSign is not ssh.AlgorithmSigner: missing method SignWithAlgorithm

goroutine 1 [running]:
github.com/42wim/httpsig.(*rsaAlgorithm).Sign(0x39df2278e5a0, {0x13bcfe0, 0x1dc1120}, {0x0?, 0x0?}, {0x39df230013b0, 0x64, 0x70})
	github.com/42wim/httpsig@v1.2.4/algorithms.go:214 +0x399
github.com/42wim/httpsig.(*asymmSigner).signSignature(0x39df22cfc1c0, {0x0, 0x0}, {0x39df230000e0?, 0x39df22f8e990?})
	github.com/42wim/httpsig@v1.2.4/signing.go:166 +0x72
github.com/42wim/httpsig.(*asymmSigner).SignRequest(0x39df22cfc1c0, {0x0, 0x0}, {0x39df227b6bc0, 0x32}, 0x39df22b9e140, {0x0?, 0x179ee90705b74d03?, 0xa4179c466c2c49?})
	github.com/42wim/httpsig@v1.2.4/signing.go:138 +0xbd
github.com/42wim/httpsig.(*asymmSSHSigner).SignRequest(0x13c1210?, {0x39df227b6bc0?, 0x39df228f4348?}, 0x1105b04?, {0x0?, 0x39df2278e570?, 0x3?})
	github.com/42wim/httpsig@v1.2.4/signing.go:189 +0x36
code.gitea.io/sdk/gitea.(*Client).SignRequest(0x39df22acdba0, 0x39df22b9e140)
	code.gitea.io/sdk/gitea@v0.24.1/httpsign.go:208 +0x769
code.gitea.io/sdk/gitea.(*Client).doRequest(0x39df22acdba0, {0x10fd159, 0x3}, {0x39df228f60a0, 0x1b}, 0x0, {0x0?, 0x0?})
	code.gitea.io/sdk/gitea@v0.24.1/client.go:375 +0x975
code.gitea.io/sdk/gitea.(*Client).getResponse(0x39df2295a340?, {0x10fd159?, 0x1b?}, {0x39df228f60a0?, 0x1?}, 0x1?, {0x0?, 0x0?})
	code.gitea.io/sdk/gitea@v0.24.1/client.go:470 +0x6c
code.gitea.io/sdk/gitea.(*Client).getParsedResponse(0x39df22f8ee90?, {0x10fd159?, 0x1?}, {0x39df228f60a0?, 0x39df22f8eea8?}, 0xdf5791?, {0x0?, 0x0?}, {0xf4c5c0, 0x39df228f43f0})
	code.gitea.io/sdk/gitea@v0.24.1/client.go:496 +0x30
code.gitea.io/sdk/gitea.(*Client).ListMyRepos(0x39df22acdba0, {{0x1, 0x1e}})
	code.gitea.io/sdk/gitea@v0.24.1/repo.go:175 +0x12e
code.gitea.io/tea/cmd/repos.RunReposList({0x1d99f40?, 0x13c2cc8?}, 0x1d99f40)
	code.gitea.io/tea/cmd/repos/list.go:114 +0x409
github.com/urfave/cli/v3.(*Command).run(0x1d99f40, {0x13c2cc8, 0x39df229fccc0}, {0x39df22c54450, 0x1, 0x1})
	github.com/urfave/cli/v3@v3.8.0/command_run.go:364 +0x2f19
github.com/urfave/cli/v3.(*Command).run(0x1d8dd00, {0x13c2cc8, 0x39df229fcb10}, {0x39df22b87500, 0x2, 0x2})
	github.com/urfave/cli/v3@v3.8.0/command_run.go:298 +0x2745
github.com/urfave/cli/v3.(*Command).run(0x39df22c56588, {0x13c2cc8, 0x39df229294d0}, {0x39df22b8d900, 0x3, 0x4})
	github.com/urfave/cli/v3@v3.8.0/command_run.go:298 +0x2745
github.com/urfave/cli/v3.(*Command).Run(...)
	github.com/urfave/cli/v3@v3.8.0/command_run.go:93
main.main()
	code.gitea.io/tea/main.go:21 +0x34f
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.05 (Yarara), 26.05.20260820.5880666`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/yksqyaznir5maq7m4npq20ajrkf76jkb-source`

### Notify maintainers

@r-ryantm
@j4m3s-s 
@techknowlogick 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555438
