From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Headscale: PR #467811 breaks `dns.extra_records_path` usage
Date: Fri, 30 Jan 2026 00:28:30 +0000
Message-ID: <485185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485185
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

PR #467811 added `dns.extra_records` with `default = [ ]`, which is now always included in generated `headscale.yaml`. When users set `dns.extra_records_path` for dynamic DNS records, both settings appear, causing headscale to fail with:

```
Fatal config error: dns.extra_records and dns.extra_records_path are mutually exclusive
```

This allows `extra_records_path` to work without conflict while maintaining the ability to set static records when needed via `extra_records = [...]`.

### Steps to reproduce

use dns.extra_records_path option

### Expected behaviour

should not include extra_records if extra_records_path exists

### Notify maintainers

@SuperSandro2000 @x123  @kradalby @Misterio77 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485185
