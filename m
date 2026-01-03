From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: accept more symlink patterns for /etc/localtime
Date: Sat, 03 Jan 2026 16:32:46 +0000
Message-ID: <475466.c3707177890@nixpkgs.nixlore.dev>
In-Reply-To: <475466@nixpkgs.nixlore.dev>
References: <475466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475466#issuecomment-3707177890
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seemed to have resulted as a side-effect of https://github.com/systemd/systemd/commit/0dc39dffbd4525e79d7a1537b5c95780ba4f9727 for these symlink targets to loose their `../`, so the checks we patched in stopped working.

I tried building  `nixosTests.timezone` from this PR, but there's been various unrelated build failures. I cherry-picked this commit on top of `origin/master`, and was able to run the test successfully. So let's get this in!
