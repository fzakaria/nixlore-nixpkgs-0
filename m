From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Tue, 06 Oct 2026 19:29:09 +0000
Message-ID: <563416.r5433314887@nixpkgs.nixlore.dev>
In-Reply-To: <563416@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#pullrequestreview-5433314887
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@booxter the tl;dr for you is that I'd like to have a test of this that also runs on Linux. In other words, some flag to run nspawn tests inside a VM (that's undocumented, people really shouldn't use this and I don't want to do any stability guarantees on this) and a test-case making use of this.

----

So, I have mixed feelings about this Darwin topic: on one hand I'm aware that this is a popular platform for developers and people are using this to hack on nixpkgs or other code-bases making use of this.

At the same time, I've been repeatedly worried that Darwin is holding us back feature-wise. With all due respect, I believe that it's at the end of the day an inferior platform and while there's a lot of innovation happening on the Linux side (see e.g. the whole machinery around virtiofs or AF_VSOCK or proper namespaces in general) Darwin isn't catching up and there's no way to test any of this without paying a lot of money to purchase special hardware.

I __do not intend to block this__ for the reasons in the first paragraph, but I have some things I do need to insist on. I guess most of these things are obvious and kinda how we operated in the past, but given the influx of new Darwin-specific things I want to be explicit about them:

* if we can innovate, but Darwin lacks support for a new feature, Darwin will still be left behind by default (past examples are AF_VSOCK for an SSH backdoor or the nspawn backend). Darwin-support can be added later, as long as we don't break assumptions tests have on Linux.

  In fact this PR is a __positive example__ of what I mean, I do like the approach of running the nspawn driver in a VM, even though this gives us a bit of overhead in total.

* Whenever we can have automated tests, we should add those. Ideally keep the test-suite runnable on Linux.

  @booxter  A concrete proposal for this PR: add some internal, undocumented flag that turns on this behavior of running nspawn in VM on a Linux builder and write a test that makes use of this. That's the easiest way to ensure people who only have Linux machines don't regress on this.

* Do we have any person who possesses Darwin hardware and has knowledge in how this works that we can ping? Just nixos/darwin? I guess if there's reason to believe that a change might break Darwin, I think it's important to have somebody to ping and assess potential breakage. I won't be doing that myself[1]. I don't want to set expectations on response time since that's a volunteer project for a lot of people, so all I'm going to say is that it would be nice if "potential Darwin breakage" doesn't delay nice features for months.

----

I'm sorry that I'm turning this into a bit of a meta-discussion here.
If there's much to discuss I'm fine with moving this elsewhere. Also, if there's no disagreement from @tfc or @kmein, I'm going to document this (once I find an appropriate place to document this).

[1] While I have a NixOS-related job, almost none of my nixpkgs work is in scope for it and thus (sadly) stuff I do in my free time. Hence I take the freedom of imposing some boundaries.
