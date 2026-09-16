From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/davis: fix Doctrine unix-socket DSN parameter name
Date: Wed, 16 Sep 2026 11:21:30 +0000
Message-ID: <563787.r5221963106@nixpkgs.nixlore.dev>
In-Reply-To: <563787@nixpkgs.nixlore.dev>
References: <563787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563787#pullrequestreview-5221963106
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good catch! Thanks for the fix. 

The test passes with both `socket` and `unix_socket`, so it doesn’t actually catch the regression.

Doctrine ignores the unrecognized `socket` parameter. The connection still works here because `localhost` selects PHP’s default Unix socket, which matches MySQL’s socket path. Using  `unix_socket` explicitly selects the intended socket instead of relying on that default.

Please make the test an actual regression test and update the comments.. or just remove them. Those are redundant AI generated comments that are really not necessary in my opinion, especially when they're false.
