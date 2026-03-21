From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.taskw-ng: fix build
Date: Sat, 21 Mar 2026 22:33:58 +0000
Message-ID: <501431.r3987019081@nixpkgs.nixlore.dev>
In-Reply-To: <501431@nixpkgs.nixlore.dev>
References: <501431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501431#pullrequestreview-3987019081
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWICT something else went wrong here: As part of the last python-updates iteration, this package was [bumped](https://github.com/NixOS/nixpkgs/commit/f1e973e23daeef6c26f054ebf687927885f558de) from 0.2.7 to 2.0.0, but 2.0.0 is a tag upstream kept from the [old taskw project](https://github.com/ralphbean/taskw) (compare [taskw-ng 2.0.0](https://github.com/bergercookie/taskw-ng/tree/2.0.0) and [taskw 2.0.0](https://github.com/ralphbean/taskw/tree/2.0.0), both had their last commit ~4 years ago). Instead, the latest tag specific to taskw-ng seems to be [v0.2.7](https://github.com/bergercookie/taskw-ng/tree/v0.2.7) (last commit ~2 years ago). Looking at PyPI history supports this hypothesis: [taskw on PyPI](https://pypi.org/project/taskw/#history), [taskw-ng on PyPI](https://pypi.org/project/taskw-ng/#history).

I'd either:

- Downgrade to 0.2.7, set a more specific `passthru.updateScript` (maybe we'd also need to set `passthru.skipBulkUpdate = true`? Haven't tested this)
- Drop taskw-ng. Upstream looks pretty abandoned, the package doesn't have any consumers in nixpkgs, and it doesn't seem to be very popular in general.
