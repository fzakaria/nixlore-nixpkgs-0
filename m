From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/neo4j: Unrecognized setting dbms.ssl.policy.default.trust_all
Date: Thu, 25 Dec 2025 20:15:15 +0000
Message-ID: <474188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474188
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Possible problem with neo4j module.

### Steps to reproduce

```nix
{
  services.neo4j = {
    enable = true;
    bolt.sslPolicy = "default";
    https.sslPolicy = "default";
    ssl.policies.default.allowKeyGeneration = true;
  };
}
```
Check `journalctl -u neo4j`

### Expected behaviour

Certificate configuration

### Screenshots

_No response_

### Relevant log output

```console
> Validating Neo4j configuration: /var/lib/neo4j/conf/neo4j.conf
> 1 issue found.
> Error: Unrecognized setting. No declared setting with name: dbms.ssl.policy.default.trust_all. Cleanup the config or disable 'server.config.strict_validation.enabled' to continue.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.12, NixOS, 25.11 (Xantusia), 25.11.20251215.c8cfcd6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/1pga6kbxmh6i8pylg4w7k88xksx3lwvx-source`

### Notify maintainers

Module is not being maintained anymore...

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474188
