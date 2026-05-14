From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add option to filter log output for specific systemd units
Date: Thu, 14 May 2026 22:41:15 +0000
Message-ID: <509655.c4455304572@nixpkgs.nixlore.dev>
In-Reply-To: <509655@nixpkgs.nixlore.dev>
References: <509655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509655#issuecomment-4455304572
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ok. I understand that the log filtering mechanism that is introduced in this PR may not be of value for CI logs in nixpkgs. This is because someone may be updating libc which will cause e.g. the postgresql integration test to be executed and it may then fail. The maintainers of postgresql may then be looking at the test logs

This isn't what I said. I didn't argue from the nixpkgs perspective at all, my point is that I don't see the value of this feature for downstream use-cases.

This isn't about a test-case testing postgresql:when you have an integration-test for a piece of software, you test (by definition) that it correctly interacts with other software. One example I cited is postgresql as software connecting to a database is quite common.

The update isn't about the update of  core lib like glibc. When a downstream application updates its nixpkgs input and you get a major update of e.g. postgresql, you potentially need to adapt the configuration. As the person doing such maintenance tasks in a downstream application, I do want to see these kinds of issues as well.

Or more broadly speaking, if my application negatively impacts another service (see the deadlock example above), then I also want to see logs. This is what I meant with integration tests are more than just the service you're testing.

I hope that clears up my point a bit.

> You suggested systemd event based filtering but as I understand it will have the same disadvantages that this approach has e.g. some early systemd parts may randomly fail and then you will never know about it because you start listening to the logs only later

But if you're only testing the userspace, that's not a concern at all, no? I'd argue that this shouldn't be the default, but I think this can be valuable for a whole lot of services actually.

> So far you have argued against the approach in this PR but not against its motivation. So I assume that you agree that the current log flood of the test driver is a problem.

I mean, I agree that kernel logs are for tests of userspace services de-facto non-actionable. One can say the same for a bunch of low-level things including stage-1-logs (incidentally, I'd argue that the log messages in `journalctl -t systemd` are actually useful, I once worked in an environment where that part wasn't logged due to a misconfiguration and this made debugging a whole lot of problems extremely painful).

So to summarize, I think I agree, but to a lesser extent. Possible approaches (non-exhaustive) to do the things I think make sense would be:

* the sd_notify stuff we talked about
* perhaps deny-listing services to log instead of allow-listing (to be clear, I'm brainstorming, I haven't thought this out deeply)

Now that I'm taking a step back, how do you think the situation is with the container backend? The log volume is drastically down there, no?
