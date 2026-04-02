From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evolution(-ews): Authentication with Kerberos doesn't work
Date: Thu, 02 Apr 2026 08:39:58 +0000
Message-ID: <505951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505951
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I'm trying to use Evolution with the EWS plugin to connect to a mail server that uses Kerberos for authentication. Kerberos works for everything else (websites, IMAP with Thunderbird), so I can confirm that's correctly set up.

When filling in my account details in Evolution, I choose to use Kerberos authentication. Then I click "Fetch URL" to fetch the OAB URL and this immediately gives me a password popup instead of using Kerberos. Even if I input a correct password there, it never retrieves the OAB URL.

If I enter the correct OAB URL (retrieved externally) and finish my account setup, Evolution shows a red error banner at the top of the screen with this text:
```
Failed to open folder.

The reported error was “GSSAPI authentication failed”.
```

This is not an Evolution (EWS) bug but a nixpkgs bug, since the same Evolution (EWS) versions work correctly with the same mailserver on both Debian and Arch Linux.

### Steps to reproduce

1. Authenticate against a Kerberos server (like Active Directory) with `kinit`
2. Set up Evolution to use EWS with Kerberos authentication

### Expected behaviour

Authentication works successfully like on other Linux distributions.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.20, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dj9rm8vy5k06wsy0793xa5q9whlf1rv5-source`


### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505951
