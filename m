From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Tue, 15 Sep 2026 14:29:24 +0000
Message-ID: <547171.c5681986866@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#issuecomment-5681986866
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently we cannot detect if a generator without dependents (a root generator) fails regenerating.
> ...

@Qubasa 

The transaction ID is pretty much equivalent to the ID we already store in the metadata. We already track parent staleness!

There's two reasons a root generator might regenerate:
- The user passed `--set` or `--generate`, forcing it to regenerate
- One (or more) of its files are missing (perhaps the user added a new file to the configuration!)

If we're in the latter case, then a failing generator will not break anything (the files are set after the generator runs). If we're in the former, then we'll keep regenerating as long as the user passes the same flags in future invocations. Whether we should keep regenerating even if the user removes those flags is questionable (I'd argue we shouldn't, hence why that's currently not the case).

Implementing the other behavior (remembering the failure even if the user stops passing the flags) wouldn't require any big change (we'd simply invalidate the metadata before running the generator).

I will say, this behavior isn't unique to root / dependency-less generators! Consider the following scenario: the user defines secrets A, B, and C. At first, B depends on A, and generation goes perfectly fine. Then, the user adds C as another dependency of B. The CLI detects the staleness of B (it's dependency list changed!), so an update is triggered. Say the update fails in this case, and the user once again removes C from B's dependencies. Since the dependency list matches the on-disk metadata, the CLI will now no longer attempt to regenerate B (even though it failed in the past!). This happens for the same reason the root-generator scenario you described happens, although I think it is what one would expect!
