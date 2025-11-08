From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.fetchtorrent: verify and delete in postFetch
Date: Sat, 08 Nov 2025 19:07:16 +0000
Message-ID: <458193.r3438538105@nixpkgs.nixlore.dev>
In-Reply-To: <458193@nixpkgs.nixlore.dev>
References: <458193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458193#pullrequestreview-3438538105
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:heavy_check_mark:  Test output name is still sensitive to all implementation details (i.e. `drvPath`)
:heavy_check_mark:  Only produces empty directories
:heavy_check_mark:  Fails when I sabotage one of the sha512s

What's a bit surprising to me is that the sha512 check produces a warning and then we fail in the comparison against the empty dir hash.
That could confuse someone.

Instead of a warning, perhaps you could log a custom error message like `TEST FAILED: hash mismatch detected`, and then `exit 1` so that we don't get the weird comparison to the empty dir hash.
