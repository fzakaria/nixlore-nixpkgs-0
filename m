From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.platforms: preprocess instead of generating at eval time
Date: Thu, 03 Sep 2026 15:32:27 +0000
Message-ID: <550871.c5528093433@nixpkgs.nixlore.dev>
In-Reply-To: <550871@nixpkgs.nixlore.dev>
References: <550871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550871#issuecomment-5528093433
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems a little silly to also require updating the tests when we add a new system

Yeah, I see that but that's the nature of test fixtures.

I'd almost say it's a feature? Requiring the test to be touched when you add a system forces you to manually verify that your change actually did what you intended it to do. I expect systems to change very rarely and if they do, should really not break unnoticed.

(I only just saw that the comment in the previous tests file actually brings the same argument ':D)

I suppose we could reduce the set of tests or, perhaps even better, make the comparison a `>=` rather than a `==`; verify that the systems contain a known subset (e.g. is x86_64-linux still present? That should never fail.).
