From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Wed, 10 Sep 2025 02:34:00 +0000
Message-ID: <438765.c3272981728@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3272981728
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure what's the deal here. People already are on broken kernel, and we're not able to disable tailscale test for that very kernel to unblock updates? Imagine something like Redhat Enterprise Linux would have a broken update path like this because of some bug and some weird RPM would stall further upgrades? Are we afraid that without a test we'll have bad tailscale? We already identified it has nothing to do with tailscale. Someone should probably add some code to the test to just skip if it is a run on a broken kernel version and that would unblock many users once a new kernel is released. C'mon, let's do it.

The issue, as mentioned previously, is that this test is for useful code that we do want to test and ensure works. Disabling it could theoretically lead to regressions in some cases, so just skipping the test may not be a great idea. Further, the only way to detect a working or broken kernel would be at test time, and that would necessitate a larger diff than I'd be comfortable adding, so I would rather wait until an upstream release or at least patch for this bug is added, which we could pull until a release is available.
