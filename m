From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add option to filter log output for specific systemd units
Date: Fri, 01 May 2026 22:19:57 +0000
Message-ID: <509655.c4361908953@nixpkgs.nixlore.dev>
In-Reply-To: <509655@nixpkgs.nixlore.dev>
References: <509655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509655#issuecomment-4361908953
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarize my comment below, I believe it's too easy to use this feature wrong which is the reason I'm not convinced.

> Usually, the user will know what units are running in the test and which of them are relevant since they have defined the test.

I believe this is where we disagree: by nature, an integration test not only contains your software, but also its surroundings. For instance a database, an object store, a desktop environment (for "foundational graphical applications such as a screensaver having logs from the DE itself is probably useful).

A user that is tasked to find a set of relevant service units not only needs to know the implementation of their own software, but also the implementation of these surroundings. To get back to my example of postgresql: the naive way of doing that is to add postgresql.service. But that means you don't get any logs from postgresql-setup.service which may be relevant as well.

> I agree. Can you help me understand how this relates to this PR?

Just to be clear, my paragraph above tries to answer this from a different angle, hope that helps.

> other unexpected condition the test fails, e.g. missing free disk space

This kinda makes it sound like it'd be an exception, however there are more scenarios I have in mind:

* you update your nixpkgs input and the config format of a peripheral service (see the examples above) changes.
* a bug inside the software I'm testing causes an error condition in a peripheral service (e.g. a deadlock in a database).
* a peripheral service contains a bug that is tampering with your setup (that's also information you want to learn from an integration test I'd argue!)

With a user not finding the correct set of services at the first try (and there's no real way of giving feedback that interesting logs are excluded!) it means you'd need to make an educated guess and rerun a service (i.e. a significantly higher feedback loop) to diagnose such an issue. Even worse, the last two examples I gave are usually racy, so after rerunning the test you might just not be able to reproduce it again.
