From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: refactor into one derivation, 1.0.33.0 -> 1.0.35.0
Date: Fri, 10 Jul 2026 19:02:28 +0000
Message-ID: <540204.c4938612658@nixpkgs.nixlore.dev>
In-Reply-To: <540204@nixpkgs.nixlore.dev>
References: <540204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540204#issuecomment-4938612658
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, there would be an upstream Makefile that builds everything in one go and we would only have to provide `npmDeps`, `nugetDeps`, etc.
I think most people in Nixpkgs don't like functions like `buildNpmPackage` for that reason and prefer to do everything using hooks, this gets us one step closer to that.
Another advantage of this single derivation is how much repetition it avoids.

> making iteration slower if you're just tweaking the backend or the frontend

I'd argue that's not much of a concern here since it builds very fast anyway.
