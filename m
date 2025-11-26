From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchtorrent: don't run these tests on Hydra
Date: Wed, 26 Nov 2025 09:58:56 +0000
Message-ID: <464999.c3580536196@nixpkgs.nixlore.dev>
In-Reply-To: <464999@nixpkgs.nixlore.dev>
References: <464999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464999#issuecomment-3580536196
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is an appropriate temporary workaround, but ideally we _would_ be running these tests on Hydra.

In particular, the things that kicked off the current flurry of activity in tests.fetchtorrent were #432001 and #432091. It looks like these tests were previously failing, and because Hydra wasn't running the tests because the output was unfree, nobody noticed for some time. I'd like to avoid that happening again!

I don't use Darwin, and I don't have a good sense of the runtime environment for the Hydra Darwin builds, so I'm not sure what might be causing the problems there. Ideally we'd fix the underlying problem, but I don't think I can be much help there, so some way to mitigate the impact makes sense.

I think my proposal would be to disable these tests on Darwin only, and optionally add a timeout so future similar problems aren't quite so expensive.
