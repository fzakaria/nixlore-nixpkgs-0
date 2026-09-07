From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/gocron: fix flakiness
Date: Mon, 07 Sep 2026 21:20:11 +0000
Message-ID: <561014.c5575732781@nixpkgs.nixlore.dev>
In-Reply-To: <561014@nixpkgs.nixlore.dev>
References: <561014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561014#issuecomment-5575732781
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also tried using container tests but failed with my system configuration not being ready and the documentation not being very clear at the time.

You can find the required setup here: https://nixos.org/manual/nixos/unstable/#sec-running-nixos-tests-requirements

> I agree the tests were flaky, but for me it never was noticeable in practice. Still good to have, of course.

They failed quite consistenly due to the flakiness in hydra (in fact, not a single successful run :sweat_smile:): https://hydra.nixos.org/job/nixos/unstable/nixos.tests.gocron.x86_64-linux. Everything tends to move a bit slower on hydra, you need to assume longer timeout thresholds than your typical developer machine.

> Are you interested in becoming a maintainer? I adapted the build process for 0.11.0 in my recent PR, but apart from that it is not much work to do normally. I would appreciate to have another pair of eyes handling the updates.

I'm currently just doing a pass over various failing hydra tests, I'm not actually using gocron myself. But feel free to ping me on random PRs if you want a second pair of eyes, or if you're unsure about something. I frequently review a lot of various stuff :)
