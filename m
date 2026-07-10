From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CI checkout action: retry transient GitHub Contents API 502 responses
Date: Fri, 10 Jul 2026 08:34:26 +0000
Message-ID: <540245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540245
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The custom nixpkgs checkout action intermittently fails before any Nix check starts. Its `github.rest.repos.getContent` request for `ci/pinned.json` receives an HTTP 502 response containing GitHub's HTML `Unicorn!` error page.

In a sample from 05:30 to 08:13 UTC on 2026-07-10, 49 PR workflow runs started. Eight failed, and seven of those failures across six PRs were this same checkout error. The matching failures occurred between 06:14 and 08:04 UTC.

Affected runs:

- `mcpelauncher`, `Eval / compare`: https://github.com/NixOS/nixpkgs/actions/runs/29073316447/job/86299894540
- `mago`, `Lint / nixpkgs-vet`: https://github.com/NixOS/nixpkgs/actions/runs/29074926178/job/86304351476
- `putzen`, `Build / x86_64-linux`: https://github.com/NixOS/nixpkgs/actions/runs/29076652109/job/86309708885
- `unifi`, `Lint / treefmt`: https://github.com/NixOS/nixpkgs/actions/runs/29077503121/job/86312413048
- `scenefx`, `Build / aarch64-darwin`: https://github.com/NixOS/nixpkgs/actions/runs/29077849143/job/86313526090
- `unifi`, `Eval / misc`: https://github.com/NixOS/nixpkgs/actions/runs/29077977093/job/86313973672
- `bundlerApp`, `Eval / aarch64-linux`: https://github.com/NixOS/nixpkgs/actions/runs/29078599166/job/86315976250

### Steps to reproduce

1. Open one of the affected Actions jobs listed above.
2. Expand the failed checkout step.
3. Observe that `getPinnedSha` receives an HTTP 502 response for `ci/pinned.json` and the step reports `retries: 0`.

### Expected behaviour

Transient GitHub API 5xx responses should be retried so unrelated PR checks can proceed.

### Screenshots

_No response_

### Relevant log output
```console
RequestError [HttpError]: <!DOCTYPE html>
<title>Unicorn! · GitHub</title>
status: 502
url: https://api.github.com/repos/NixOS/nixpkgs/contents/ci%2Fpinned.json?ref=...
retries: 0
```
### Additional context

The affected requests had between 14371 and 14978 of 15000 core API requests remaining. Representative GitHub request IDs are `0401:23E7A0:CF157B6:D1F4BD1:6A508ECC` and `8410:285097:83D13:BD546:6A50A2A2`.

The failures occurred on `ubuntu-24.04`, `ubuntu-24.04-arm`, and `macos-14`. They affected both synthetic merge refs and normal target refs. Affected refs checked afterward successfully returned `ci/pinned.json`.

`actions/github-script` does not retry requests by default. Its documented `retries` input supports retrying failures, and HTTP 502 is not one of the default retry-exempt status codes:

https://github.com/actions/github-script#retries

A small resilience fix would be to configure the `actions/github-script` step in `.github/actions/checkout/action.yml` with:
```yaml
with:
  retries: 3
```
#467901 reports an HTTP 401 authentication failure in the same API call. The current failures are transient HTTP 502 responses and require different handling. I did not find an existing nixpkgs issue or open PR for this exact failure.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

### System metadata

GitHub Actions runners: `ubuntu-24.04`, `ubuntu-24.04-arm`, and `macos-14`

### Notify maintainers

@NixOS/nixpkgs-ci

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540245
