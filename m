From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops_unstable_minimal: does not work under NixOS 25.11
Date: Fri, 05 Dec 2025 13:57:27 +0000
Message-ID: <467844.c3617033823@nixpkgs.nixlore.dev>
In-Reply-To: <467844@nixpkgs.nixlore.dev>
References: <467844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467844#issuecomment-3617033823
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this issue.

Apparently `pipes` belonged to Python's standard library, but was then deprecated and now removed: https://docs.python.org/3/library/pipes.html

I would surmise that it shouldn't be too hard to rewrite nixops to use the designated replacement `subprocess` instead of `pipes`, but unfortunately I will very likely not have the time.
