From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/setup-hooks/multiple-outputs.sh: export varNames
Date: Wed, 17 Dec 2025 22:51:38 +0000
Message-ID: <471627.c3667503173@nixpkgs.nixlore.dev>
In-Reply-To: <471627@nixpkgs.nixlore.dev>
References: <471627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471627#issuecomment-3667503173
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for opening this.

By doing this we blur the lines between stdenv variables and process environments, and some surprising dependencies could creep in. It makes stdenv harder to change because we won't have any clue about where this variable ends up getting used.

I don't see anything in the `libxmlb` package definition that refers to `$outputLib`, which I guess could be indicative of aforementioned problem.
Do you think this is the only kind of solution? It just doesn't feel quite right architecturally.
