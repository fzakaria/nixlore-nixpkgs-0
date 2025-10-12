From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspi-utils: init at 0-unstable-2025-10-02
Date: Sun, 12 Oct 2025 13:48:25 +0000
Message-ID: <449925.c3394451293@nixpkgs.nixlore.dev>
In-Reply-To: <449925@nixpkgs.nixlore.dev>
References: <449925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449925#issuecomment-3394451293
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made another commit to https://github.com/SFrijters/nixpkgs/tree/raspi-utils which uses a patch / `replaceVars` approach. I skimmed through the source files and hopefully caught most of them.

Remaining problem: the current implementation does not work because of infinite recursion - is it possible to defer to the `$out` path inside `replaceVars` somehow?

`which` seems to be used only to check that a command exists, so maybe we can use `command -v` instead and drop that dependency entirely. I'm not sure if `git` is ever on an active code path for us.
