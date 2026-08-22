From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: bound a single retry attempt separately from the total budget
Date: Sat, 22 Aug 2026 16:37:14 +0000
Message-ID: <554716.c5381458061@nixpkgs.nixlore.dev>
In-Reply-To: <554716@nixpkgs.nixlore.dev>
References: <554716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554716#issuecomment-5381458061
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 yeah: this proposal guards against attempt-level time-outs, allowing to do multiple tries even for the failure-mode of time-out itself. that's also why distinct time-out durations would have to be specified at some level - and sensible values may depend on business logic, hence exposing that to the caller side: if such durations were the same, then just 1 timed-out attempt would fit in your total time-out.

that said, there is overlap w.r.t. handling of the total time-out, as you noticed, so getting theirs landed might simplify out the `_AttemptBudget` over here.
i'll mark this as draft then until it lands.
