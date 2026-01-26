From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meilisearch: missing build information
Date: Mon, 26 Jan 2026 20:32:23 +0000
Message-ID: <484141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484141
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `VERGEN_*` environment variables are not defined during build of `meilisearch`. So when querying the `GET /version` endpoint or viewing logs, it will report "unknown" for `commitSha` and `commitDate`.

### Steps to reproduce

* `curl -X GET -H 'Authorization: Bearer ...' [::1]:7700/version`
* `journalctl -u meilisearch`

### Expected behaviour

API should return appropriate commit SHA and date for the specified release

### Screenshots

_No response_

### Relevant log output

```console
# curl -X GET -H 'Authorization: Bearer ...' [::1]:7700/version
{"commitSha":"unknown","commitDate":"unknown","pkgVersion":"1.33.1"}

# journalctl -u meilisearch
...
... meilisearch[25515]: Environment:                "production"
... meilisearch[25515]: Commit SHA:                "unknown"
... meilisearch[25515]: Commit date:                "unknown"
... meilisearch[25515]: Package version:        "1.33.1"
...
```

### Additional context

Upstream uses these environment variables as part of build to fill in the above:

* `VERGEN_GIT_SHA` 
* `VERGEN_GIT_COMMIT_TIMESTAMP`
* `VERGEN_GIT_DESCRIBE` (maps to the tag)

https://github.com/meilisearch/meilisearch/blob/2fae081e650eca6f1ad8a940aebd4863bf867944/Dockerfile#L12

Note: this is very low hanging fruit in my opinion, but would be nice to get it in sync with upstream. I may possibly pick this up later.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/d2njrchsqxhxj82x14iqxmwrak4gddbv-source`

### Notify maintainers

@happysalada @bbenno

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484141
