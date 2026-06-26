From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blesh: No keyboard input after latest updates
Date: Fri, 26 Jun 2026 16:47:44 +0000
Message-ID: <535733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535733
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I'm getting no keyboard input after using the latest version of ble.sh from nixpkgs.

I have tried the recommended steps to isolate the error (from the blesh issue mentioned bellow):
```console
$ cp ~/.bash_history ~/.bash_history.backup20240821 # Please back up your shell command history
$ INPUTRC=/dev/null bash --noprofile --norc
$ source /path/to/ble.sh --norc
<--- Does the problem reproduce here? YES
```
I also tried clearing the cache:
```bash
bash "$(blesh-share)/ble.sh" --clear-cache
```
It did not solve the issue.

Last version that works: https://github.com/NixOS/nixpkgs/blob/4e464d9ca765b1654a7c7ef30053925cf2904c2b/pkgs/by-name/bl/blesh/package.nix

I also tried overriding only the version, like this:
```nix
blesh.overrideAttrs {
  version = "nightly-20260310+b99cadb";
  src = fetchFromGitHub {
    owner = "akinomyoga";
    repo = "ble.sh";
    rev = "b99cadb4520a1fdec0067fdc007b39cc905ecbad";
    fetchSubmodules = true;
    hash = "sha256-LXDow/4yv3V0Liy12bXQ1qwO5z4u0equRO9xeJaDaWo=";
  };
}
```
It did not work. So the issue seems to be with the new build from source system.

### Steps to reproduce

I'm my scenario, all I had to do was update to latest unstable.

### Expected behaviour

I have keyboard input. Right now, I get no feedback and nothing works until I disable blesh.

### Screenshots

N/A.

### Relevant log output
```console
N/A.
```
### Additional context

Related issue in blesh: https://github.com/akinomyoga/ble.sh/issues/484
I have discussed in this issue in the past, I have tried the workarounds from there, like clearing the cache, they did not work.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

### Notify maintainers

@aiotter
@hibiday
@matthiasbeyer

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
GitHub: https://github.com/NixOS/nixpkgs/issues/535733
