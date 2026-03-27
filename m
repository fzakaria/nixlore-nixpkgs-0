From: "roock" <roock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql_18: missing oauth2 support
Date: Fri, 27 Mar 2026 17:03:45 +0000
Message-ID: <504158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504158
X-GitHub-Login: roock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Since version 18 Postgresql support oauth2 authentication, but support is not enabled in Nixpkg

References:
- https://www.postgresql.org/docs/current/libpq-oauth.html 
- https://www.postgresql.org/docs/current/install-make.html#CONFIGURE-OPTION-WITH-LIBCURL


### Steps to reproduce

Trying to connect to a postgresql 18 server with oauth2 enabled

```shell
 nix-shell -p postgresql_18 
psql --version 
psql "host=postgresql.example.com dbname=postgres user=roock oauth_issuer=https://auth.example.com oauth_client_id=postgresql oauth_scope=openid,email" 
psql: error: connection to server at "postgresql.example.com" (x.x.x.x), port 5432 failed: no OAuth flows are available (try installing the libpq-oauth package)
```


### Expected behaviour

Authentication should success.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.77, NixOS, 25.11 (Xantusia), 25.11.8107.1073dad219cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11"`
 - nixpkgs: `/nix/store/x3g5fh0i9rlg7z97pgs0g8crxmihkk8k-nixos-25.11/nixos`


### Notify maintainers

@Ma27 @thoughtpolice @wolfgangwalther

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
GitHub: https://github.com/NixOS/nixpkgs/issues/504158
