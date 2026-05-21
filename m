From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Thu, 21 May 2026 19:14:10 +0000
Message-ID: <522703.c4511967738@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4511967738
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Have you checked with different versions of sqlite? In the dump is there anything that looks like it might be time/date related?

Oh you mean in the data itself? This is already handled correctly, as we'd have hash issues already beyond the non-determinism from the db's metadata already. Or did you mean something else like order of the data? We can't really sort -n it because it's sql, but the order has been consistent so far, I didn't yet encounter any issues with that. The metadata that could be problematic (like the internal sql version of the db) is specifically removed by the dump step. It doesn't make sense to look at past versions of sqlite that aren't being used in the generation of the dump, as those will never get used. Only future versions remain relevant. Currently, there is only one version of the sqlite tool in nixpkgs.
