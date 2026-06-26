From: "pflovv" <pflovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_codex_0.139.0_=E2=86=92_0.142.2_/_track_upstrea?= =?utf-8?q?m_SSD_write_issue?=
Date: Fri, 26 Jun 2026 09:00:19 +0000
Message-ID: <535553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535553
X-GitHub-Login: pflovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Package name

codex

### Upstream version

0.142.2

### Nixpkgs version

0.139.0

### Changelog

https://github.com/openai/codex/releases/tag/rust-v0.142.2

### Additional context

Please update codex from 0.139.0 to the latest upstream stable release, and please also track the upstream SSD-write issue affecting Codex’s local SQLite feedback logs.

Upstream issue source:

https://github.com/openai/codex/issues/28224

That upstream report says Codex continuously writes large amounts of data to:

~/.codex/logs_2.sqlite
~/.codex/logs_2.sqlite-wal
~/.codex/logs_2.sqlite-shm

The reporter measured about 37 TB written over ~21 days of uptime and estimated roughly 640 TB/year, which could consume a large part of a consumer SSD’s rated write endurance.

There are also follow-up reports indicating that the issue may not be fully fixed in 0.142.0, for example:

https://github.com/openai/codex/issues/29814

So this request is not only for a normal version bump, but also to avoid leaving Nixpkgs users on a known problematic version and to track the first upstream release that fully fixes the excessive SQLite/TRACE logging write amplification. If 0.142.2 is not considered fixed, please consider adding a warning, marking the package as affected, or updating again as soon as an upstream fix lands.

### Notify maintainers

@delafthi @jeafleohj @malo

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535553
