From: "qappell" <qappell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: auth_basic fails with 500 error due to missing libxcrypt dependency
Date: Tue, 27 Oct 2026 21:05:28 +0000
Message-ID: <579793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579793
X-GitHub-Login: qappell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

nginx auth_basic returns a 500 Internal Server Error on password authentication attempts for hashes relying on system crypt_r() (like bcrypt or SHA-512). This regression was introduced when perl was made conditional via commit 6fc36d97bb0f568fd03ba9294ab6197239a49c96, inadvertently stripping libxcrypt from nginx's build inputs.

### Steps to reproduce

1. Set up an nginx server block with auth_basic and an auth_basic_user_file containing a bcrypt password hash.
2. Send an authenticated request to the endpoint (e.g., via curl -u user:password ...).
3. Observe an nginx-generated 500 Internal Server Error.

### Minimal reproducer

```nix

```

### Expected behaviour

nginx should successfully validate user credentials via crypt_r() without inappropriately erroring.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261026.0d12601`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Determinate Nix 3.24.1) 2.35.3`
 - nixpkgs: `/nix/store/vvldlx0jww9y25xmk8wmydyp3j76rc83-source`

### Notify maintainers

@helsinki-Jo @ma27 @leona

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
GitHub: https://github.com/NixOS/nixpkgs/issues/579793
