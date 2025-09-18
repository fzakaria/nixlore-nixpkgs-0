From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] fastcdr: 2.3.0 -> 2.3.1
Date: Thu, 18 Sep 2025 08:28:13 +0000
Message-ID: <443864.c3306171563@nixpkgs.nixlore.dev>
In-Reply-To: <443864@nixpkgs.nixlore.dev>
References: <443864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443864#issuecomment-3306171563
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we can use [`steps[*].continue-on-error`](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#jobsjob_idstepscontinue-on-error) and [`steps[*].timeout-minutes`](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax#jobsjob_idstepstimeout-minutes) to handle this particular failure mode without needing to cancel the whole job? (And more generally, separate timeouts for each step).

I'm unsure how those would work when it's the _post_ step that takes too long, though.
