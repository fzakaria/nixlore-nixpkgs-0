From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Sat, 08 Nov 2025 18:55:30 +0000
Message-ID: <459543.c3506801126@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#issuecomment-3506801126
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@patka-123 As someone who was involved in the design of RFC 140 (by-name), our primary goal was making it easier to find the right place for a package, which is important for understanding and contributing packages.

Our primary reason for removing the hierarchy information was that it would hamper the migration to by-name, which was already a significant effort; even the design phase took iirc about  a year.
We did not oppose the existence of categorization information in Nixpkgs and we were happy to learn that others cared about this and could use the new opportunity to do something better than the hierarchy.

RFC 146 and this particular metadata effort are good, because unlike the prior system, they don't¹ get in the way of contributions, and they have better structure.

@fgaz I agree it's important for you and the wider categorization team to weigh in.

I think some of the questions for the team would be:

How do SBOM folks interface with the categorization team?
Will the categorization system support output-level granularity?
Or more broadly, does the categorization team aim for a level of metadata quality that meets the needs of SBOM tooling?
Do you have time to help Tristan integrate his needs into the categories system?

Either outcome would be great:
- If you can join forces on this and reuse the same `meta.categories` infrastructure, that's a great outcome.
- Decoupling `type` and `categories` allows both attributes to evolve to meet different use cases' needs without a lot of communication overhead, uncertainty and delays. It'd be like `license`. Clear responsibilities and very adaptable to the needs of `licenses` (or here: output types).

I don't particularly care which outcome y'all agree on, as long as it's not a weird mix where nobody is happy.

-----

¹: If the problem is nitpicky review comments, the solution is for maintainers to collaborate instead of nitpicking, and/or allowing certain improvements to happen async.
