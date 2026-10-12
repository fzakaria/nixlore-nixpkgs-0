From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] git: compress closure
Date: Mon, 12 Oct 2026 20:44:37 +0000
Message-ID: <572595.c6132298091@nixpkgs.nixlore.dev>
In-Reply-To: <572595@nixpkgs.nixlore.dev>
References: <572595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572595#issuecomment-6132298091
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I've correctly understood things from the skim I've given so far, this PR replaces the current `gitMinimal` package, which in particular has a restricted set of input packages required to build it, with one of the outputs of the `git` package.

If that works, that sounds great, but I'm wary that `gitMinimal` is a very early dependency of *a lot* of packages, in the name of avoiding recursive package definitions. I think this PR will need some very careful review and testing to make sure it doesn't cause problems (or at least not problems we're comfortable living with), including for the more esoteric platforms with less well-exercised bootstrap processes.
