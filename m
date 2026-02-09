From: "pixelb" <pixelb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Mon, 09 Feb 2026 11:58:48 +0000
Message-ID: <487081.c3871296576@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3871296576
X-GitHub-Login: pixelb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pixelb FYI. One of the timeout tests maybe?

Perhaps it might be https://github.com/coreutils/coreutils/commit/e1cbe82cc
as that results in the tail(1) not being protected by timeout(1).
Though I don't see a particular problem with the test TBH.

This test may be changing soon anyway, if timeout(1) is changed to propagating all signals (SIGCONT at least),
in which case we could protect the tail with timeout here.
