From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: 0.12.2 -> 0.12.3
Date: Thu, 11 Jun 2026 15:36:46 +0000
Message-ID: <530655.c4682276070@nixpkgs.nixlore.dev>
In-Reply-To: <530655@nixpkgs.nixlore.dev>
References: <530655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530655#issuecomment-4682276070
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, actually it looks like [the orgmode test suite may be flaky](
https://github.com/nvim-orgmode/orgmode/blob/b1952f782d00f21f7f3701d83de44c6a40d52de5/Makefile#L5)

```makefile
# Re-run CI tests 3 times before failing, to avoid reporting false negatives
test-ci:
	for i in {1..3}; do nvim --headless --clean -u tests/test.lua && s=0 && break || s=$$? && sleep 1; done; exit $$s
```

Perhaps we should remove all UI tests:

- #530767
