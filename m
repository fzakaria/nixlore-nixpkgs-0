From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: run pre/post hooks automatically
Date: Tue, 13 Oct 2026 21:12:16 +0000
Message-ID: <570194.r5510015176@nixpkgs.nixlore.dev>
In-Reply-To: <570194@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194#pullrequestreview-5510015176
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am honestly surprised that this wasn't done earlier, considering how much boilerplate this will clear out. By my count, this will remove approximately 13000 lines of `runHook <whatever>`.

It is all too easy to not include `runHook` in situations where the package by itself doesn't need it, neglecting that it makes things difficult for downstream, so handling it automatically is IMO a very good idea.

I'm currently having my server build the OpenJDK packages to verify, and will approve when that completes. (Which uh, may take a while)
