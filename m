From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/problems: use generated problems for legacy field values
Date: Fri, 04 Sep 2026 11:27:38 +0000
Message-ID: <557381.c5539781615@nixpkgs.nixlore.dev>
In-Reply-To: <557381@nixpkgs.nixlore.dev>
References: <557381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557381#issuecomment-5539781615
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick diff check: the call to genAutomaticProblems in the first commit could partially apply the filter on `problem.condition config`, before `attrs` is passed.

How do you mean? Wouldn't that just be wrapping the actual function with yet another thunk? I don't see how we can access problems without passing a concrete `attrs` instance.

For the sake of completeness I've rebased and pushed a new commit that removes the old `meta.broken` check from `check-meta.nix`. So far that seems to do just the right thing.
