From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp-slim: use mcp_1
Date: Sat, 24 Oct 2026 21:59:18 +0000
Message-ID: <577109.c6390051741@nixpkgs.nixlore.dev>
In-Reply-To: <577109@nixpkgs.nixlore.dev>
References: <577109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577109#issuecomment-6390051741
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Only unversioned attributes (e.g. `pydantic`, but not `pypdantic_1`) can be included in `dependencies`, since due to `PYTHONPATH` limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.
> 
> That is caught by a hook if it ever happens, so this is rather safe to do and the rules do not match the current tooling we have and just create uncessary churn.

That's a bad argument. It might be fine in Nixpkgs, i.e., no package has both versions in its closure. But we also have to worry about downstream users who could very well end up with both versions in the transitive dependencies of something they use. In that case it would be extremely difficult for them to fix because they would have to override the `dependencies` of whichever package happens to use the versioned attribute.
