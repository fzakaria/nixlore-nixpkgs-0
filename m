From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: eval and build
Date: Thu, 09 Oct 2025 17:17:02 +0000
Message-ID: <437199.c3386826969@nixpkgs.nixlore.dev>
In-Reply-To: <437199@nixpkgs.nixlore.dev>
References: <437199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437199#issuecomment-3386826969
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation would be somewhat longer surely.  I don't think that's a big issue itself, though what I see as limiting is that the whole eval happens inside a single postgresql transaction.  Making it even more humongous certainly is a risk.  Even now we can get several minutes of hydra almost stalling because of processing this transaction and other tasks like working on jobs from the same jobset would often conflict from DB point of view.  (the biggest jobsets have something like 260k jobs now, so increase by 100k would be significant)

Overall I'd say the most limiting factor is ingestion of builds by the queue runner.  No idea if that will be significantly better by some change soon, e.g. the runner rewrite or some cache.nixos.org changes.
