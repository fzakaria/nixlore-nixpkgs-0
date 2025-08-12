From: "caplod" <caplod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: httpd: redirect status should be 301 when using forceSSL
Date: Tue, 12 Aug 2025 09:18:48 +0000
Message-ID: <433047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433047
X-GitHub-Login: caplod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

In the documentation under services.httpd.virtualHosts.<name>.forceSSL it says:

... that permanently redirects (301) all plain HTTP traffic to HTTPS...

however the default status code is 302

on line 234 in  https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/web-servers/apache-httpd/default.nix
```
if hostOpts.forceSSL then
  ''
    <IfModule mod_rewrite.c>
        RewriteEngine on
        RewriteCond %{REQUEST_URI} !^/.well-known/acme-challenge [NC]
        RewriteCond %{HTTPS} off
        RewriteRule (.*) https://%{HTTP_HOST}%{REQUEST_URI} <-- that is only a 302, it should be a 301
    </IfModule>
  ''

```
I have a PR for a fix here: https://github.com/NixOS/nixpkgs/pull/405295/

### Steps to reproduce

see above

### Expected behaviour

it should redirect with a 301 (moved permanent)

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.05 (Warbler), 25.05.20250708.88983d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/qgycgcsahrjgyjxyb48izl0lm7r02b80-source`

### Notify maintainers

@lovek323

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433047
