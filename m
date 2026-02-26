From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] supabase-py: 2.27.2 -> 2.28.0
Date: Thu, 26 Feb 2026 23:40:27 +0000
Message-ID: <494511.c3969880360@nixpkgs.nixlore.dev>
In-Reply-To: <494511@nixpkgs.nixlore.dev>
References: <494511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494511#issuecomment-3969880360
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 494511` Commit: `f8836c1ace5bfff05ce4522e9153372df228486f`
> ### `x86_64-linux`
> ❌ 2 packages failed to build:
> 
> 
> ✅ 20 packages built:
> 
> 
> Error logs: `x86_64-linux`

`python3Packages.exegol` is already failing on `master` due to `storage3` runtime dependency checks (missing `pydantic`). This PR updates the Supabase stack and fixes the `storage3` issue, but `exegol` still fails due to a strict `pydantic~=2.11.1` constraint vs nixpkgs `pydantic 2.12.x`. This should be handled in a follow-up PR (update `exegol` and/or relax the constraint).
