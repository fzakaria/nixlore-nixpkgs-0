From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] [Backport release-25.11] python3Packages.langchain*: security fix and updates; python3Packages.{uuid-utils,pymongo-search-utils}: init
Date: Sat, 03 Jan 2026 15:08:03 +0000
Message-ID: <475972.c3707118119@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972#issuecomment-3707118119
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a gross misrepresentation of what they said. Requiring a backport doesn't mean the backport is allowed to break things.

In general, of course. But (as was described in GHSA-c67j-w6g6-q2cm, which they linked) the security fix did introduce some breaking changes. I had thought that the breakage was due to that, not the genai bump (which was required by another package to get the security fix).

Fortunately, I was wrong: the breakage was due to the genai bump adding 2 fields to a dict. Filed #476622.
