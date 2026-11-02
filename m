From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjdk11: According to CheckCerts, one of eMudhra's root keys is still trusted
Date: Mon, 02 Nov 2026 09:23:43 +0000
Message-ID: <582156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582156
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I downloaded, compiled and run the the [CheckCerts.java](https://cr.openjdk.org/%7Emr/CheckCerts.java) program provided by OpenJDK (linked from https://openjdk.org/emudhra) on a freshly-updated NixOS machine, and it says:

```
BAD ROOT: CN=emSign Root CA - G1,O=eMudhra Technologies Limited,OU=emSign PKI,C=IN
```

Which seems to indicate that JDK's keystore contains a compromised certificate (see https://emudhra.we-have-a-problem.com/ for reference).

### Steps to reproduce

* `environment.systemPackages = with pkgs; [ openjdk11 ];`
* $ `wget https://cr.openjdk.org/~mr/CheckCerts.java`
* $ `javac CheckCerts.java`
* $ `java CheckCerts`

### Minimal reproducer

```nix

```

### Expected behaviour

CheckCerts.java does not report "BAD ROOT".

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

It's quite possible that I do not understand something and there is no actual issue. Still, the "BAD ROOT" report is there, which indicates a potential security problem, and I did not find references to `CheckCerts` on either GitHub or Discourse.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 26.05 (Yarara), 26.05.13375.9bb52223f4f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/23sy20ng3q5iapj7lgajlancmlfr7a50-nixos-26.05/nixos`


### Notify maintainers

@Infinidoge @FliegendeWurst @chayleaf @tomodachi94 @msgilligan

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
GitHub: https://github.com/NixOS/nixpkgs/issues/582156
