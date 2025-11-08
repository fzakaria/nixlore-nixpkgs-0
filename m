From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.fetchtorrent: verify and delete in postFetch
Date: Sat, 08 Nov 2025 22:08:14 +0000
Message-ID: <458193.c3507012078@nixpkgs.nixlore.dev>
In-Reply-To: <458193@nixpkgs.nixlore.dev>
References: <458193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458193#issuecomment-3507012078
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of a warning, perhaps you could log a custom error message like `TEST FAILED: hash mismatch detected`, and then `exit 1` so that we don't get the weird comparison to the empty dir hash.

I agree that would be sensible! Unfortunately, that makes things actively worse with the `transmission` backend. Because of the way it handles the hook, an `exit 1` there results in the Bittorrent client just continuing to run indefinitely. This way the error might be confusing, but at least the script terminates with an error!

I'm very tempted to just remove the `transmission` backend entirely -- I'm not sure it has any advantage over the rqbit one, and it has some substantial disadvantages -- but that's not a job for this PR.
