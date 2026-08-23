From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Sun, 23 Aug 2026 21:27:47 +0000
Message-ID: <501444.c5388556473@nixpkgs.nixlore.dev>
In-Reply-To: <501444@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#issuecomment-5388556473
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

force-pushed: review comments addressed, no version change.

- **reusables**: `test_extract_rar` re-enabled (`rarfile` + `unar` in `nativeCheckInputs`) - 126/126 on py3.13/py3.14
- **pgsrip**: `pythonOlder` guard dropped, `pythonRelaxDeps = true`, tests comment corrected - the 0.1.12 tag has no test suite (it landed on main post-release)
- **fastflix**: upstream test suite enabled - 503 passed / 23 skipped / 1 deselected (offscreen Qt platform; upstream's `CI=true` switch skips the local-encode integration tests; `test_version` needs network and can't pass on a tag)
- **ffmpeg-normalize**: unchanged

all touched attributes rebuilt on both the PR base and current master (`204c975a`), on python 3.13 and 3.14; `treefmt` and `ci/nixpkgs-vet.sh` pass locally.

---

disclosure per the [Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): drafted with Claude Code (claude-fable-5).
