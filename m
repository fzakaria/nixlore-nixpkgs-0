From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/vsftpd: cannot log in with `localUsers` configured
Date: Fri, 01 May 2026 16:28:29 +0000
Message-ID: <515531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515531
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

As of #420889, my attempts to log in to a vsftpd server have started failing.  I suspect the issue is that I have `services.vsftpd.localUsers` configured, and that PR changed the authentication behaviour. I have a reasonably minimal repro below.

### Steps to reproduce

I have a minimal repro repository at https://github.com/me-and/nixos-minimal-vm/tree/vsftpd.  This sets up a temporary virtual machine with vsftpd running that demonstrates the problem.

If you have flakes set up, you can do the following:

1. Run `nix run github:me-and/nixos-minimal-vm/vsftpd` in one terminal, and wait for the VM to boot up.
    *   Add `--override-input nixpkgs github:NixOS/nixpkgs?rev=5aa9012bb3fa2d27aea25623ce8b05837cf0633a` to test [the commit that merges the PR that created the regression](https://github.com/NixOS/nixpkgs/commit/5aa9012bb3fa2d27aea25623ce8b05837cf0633a).
    * Add `--override-input nixpkgs github:NixOS/nixpkgs?rev=d88899eec9a8bdaac81c97f6d2f695390337be13` for [the commit immediately before the PR is merged](https://github.com/NixOS/nixpkgs/commit/d88899eec9a8bdaac81c97f6d2f695390337be13).
3. In another terminal, run `curl -v --user vsftpdtest:12345 ftp://127.0.0.1:2121`.

In both the old and new cases, the `curl` command will fail. However, the failure _should_ be because the test VM doesn't have its network set up for a the PASV connection to succeed, and the `curl` output will include `230 Login successful.`  In the failing case, the login fails with the message `530 Login incorrect.`.

### Expected behaviour

Users can log in to the vsftpd server using their password. Or, in the case of the minimal test VM, the FTP connection doesn't fail until the user's password has been accepted.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05.20260427.1c3fe55`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source`

### Notify maintainers

Key folk involved in #420889: @Majiir @phaer 

vsftpd maintainer: @peterhoeg 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/515531
