From: "amuttsch" <amuttsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: healthchecks: Cannot resolve keyword 'n_pings' into field. (HTTP 500 on pings)
Date: Sat, 14 Feb 2026 12:07:00 +0000
Message-ID: <490368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490368
X-GitHub-Login: amuttsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After the upgrade to v4, all healthcheck pings fail with `Cannot resolve keyword 'n_pings' into field.`.

healthchecks v4 got upgraded to `django` v6, the package forces an override to django5. I think this is the issue.

### Steps to reproduce

Do a health check:

```
curl http://localhost/ping/aab57e8d-688c-4853-9ed1-a146584ea4db
```

### Expected behaviour

Ping should be successful

### Screenshots

_No response_

### Relevant log output

```console
FieldError at /ping/aab57e8d-688c-4853-9ed1-a146584ea4db

Cannot resolve keyword 'n_pings' into field. Choices are: body_raw, created, exitstatus, id, kind, method, n, object_size, owner, owner_id, remote_addr, rid, scheme, ua
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05pre944744.ec7c70d12ce2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"agenix, home-manager, nixos"`
 - nixpkgs: `/nix/store/v4i9yvfvnh5a14ig5ccmx7c3fgh2lj3v-nixos/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/490368
