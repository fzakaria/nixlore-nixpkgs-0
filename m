From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview4: prevent Xvfb reset during tests
Date: Thu, 24 Sep 2026 23:53:06 +0000
Message-ID: <566623.c5824236305@nixpkgs.nixlore.dev>
In-Reply-To: <566623@nixpkgs.nixlore.dev>
References: <566623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566623#issuecomment-5824236305
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for calling out the missing reason. GTKSourceView 4 sometimes loses its test display between tests. In [this CI run](https://github.com/nix-forge/nix-conf/actions/runs/34178900218/job/101913738659), one test failed because it could not open the display. A check with 1,000 short connections saw five failures with the original setup and none when the display was kept running. The [next CI run](https://github.com/nix-forge/nix-conf/actions/runs/34184254470/job/101929307917) passed all 23 tests. This failure is intermittent, so an unpatched build can pass too.

I narrowed this PR to GTKSourceView 4 and replaced the earlier commits with one clean commit. The GTKSourceView 5 error and its fix are no longer in this PR.

OpenAI Codex (GPT-6) helped prepare this response. I reviewed it before posting.
