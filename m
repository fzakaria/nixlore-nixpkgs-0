From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mastodon: 'SMTP-AUTH requested but missing user name' with smtp.authenticate = false
Date: Tue, 10 Feb 2026 14:45:38 +0000
Message-ID: <489109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489109
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I have a mastodon instance with a local postfix mail server that does not require authentication and I can send test emails with mailutils, but Mastodon can't.

In my configuration I have
```nix
services.mastodon.smtp = {
  fromAddress = "myemail@mydomain.com";
  host = "localhost";
  port = 25;
  authenticate = false;
};
```

but mastodon-sidekiq-all.service logs `SMTP-AUTH requested but missing user name`.

### Steps to reproduce

1. configure postfix to send emails without auth
2. set mastodon.smtp as above
3. try to reset a user's password
4. no email is sent (no logs from postfix) and mastodon-sidekiq-all logs an auth error.

### Expected behaviour

Should send emails from auth-less local postfix as configured.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.68, NixOS, 25.11 (Xantusia), 25.11.20260203.e576e3c`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.2`
- channels(root): `"nixos-25.05-small, nixos-unstable"`
- nixpkgs: `/nix/store/kgp2lkqawayipws2p64flyp06sgzzf0r-source`


### Notify maintainers

@happy-river @erictapen @Izorkin @ghuntley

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
GitHub: https://github.com/NixOS/nixpkgs/issues/489109
