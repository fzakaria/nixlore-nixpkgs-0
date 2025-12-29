From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/matrix-continuwuity: Could not automatically determine the process-level CryptoProvider from Rustls crate features
Date: Mon, 29 Dec 2025 00:11:34 +0000
Message-ID: <474916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474916
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to login using LDAP, I get an error message with a panic in a worker thread. I'm thus unable to connect to my homeserver.


### Steps to reproduce

- Enable matrix-continuwuity server with connection to a LDAP provider
- Tries to login to a LDAP account

### Expected behaviour

Login successfully

### Screenshots

_No response_

### Relevant log output

```console
déc. 29 00:50:28 skarogne conduwuit[2783346]: Could not automatically determine the process-level CryptoProvider from Rustls crate features.
déc. 29 00:50:28 skarogne conduwuit[2783346]: Call CryptoProvider::install_default() before this point to select a provider manually, or make sure exactly one of the 'aws-lc-rs' and 'ring' features is enabled.
déc. 29 00:50:28 skarogne conduwuit[2783346]: See the documentation of the CryptoProvider type for more information.
déc. 29 00:50:28 skarogne conduwuit[2783346]:
déc. 29 00:50:28 skarogne conduwuit[2783346]:     at src/router/layers.rs:190 on conduwuit:worker ThreadId(18)
déc. 29 00:50:28 skarogne conduwuit[2783346]:     in conduwuit_router::layers::panic
déc. 29 00:50:28 skarogne conduwuit[2783346]:   2025-12-28T23:50:28.358048Z ERROR conduwuit_router::request: 500 Internal Server Error, method: POST, uri: /_matrix/client/v3/login
déc. 29 00:50:28 skarogne conduwuit[2783346]:     at src/router/request.rs:105 on conduwuit:worker ThreadId(18)
déc. 29 00:50:28 skarogne conduwuit[2783346]:   2025-12-28T23:50:28.358071Z ERROR tower_http::trace::on_failure: response failed, classification: Status code: 500 Internal Server Error, latency: 7 ms
déc. 29 00:50:28 skarogne conduwuit[2783346]:     at /build/matrix-continuwuity-0.5.0-vendor/tower-http-0.6.7/src/trace/on_failure.rs:93 on conduwuit:worker ThreadId(18)
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 26.05 (Yarara), 26.05.20251225.3e2499d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0lc6kbmhkqk8vmgflpn2n1d1qb3vl2f5-source`

### Notify maintainers

@nyabinary @snaakey

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/474916
