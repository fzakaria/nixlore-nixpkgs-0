From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: do not sync nspawn containers after test
Date: Sun, 08 Nov 2026 20:08:10 +0000
Message-ID: <584926.r5819466267@nixpkgs.nixlore.dev>
In-Reply-To: <584926@nixpkgs.nixlore.dev>
References: <584926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584926#pullrequestreview-5819466267
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, sync() doesn't make sense indeed since we're on the host, however I think the motivation you're expressing here isn't correct: while everything is discarded in a nix-build run, this is also the case for QEMU images. IIRC this is used to have a consistent qcow2 in interactive scenarios.

That being said, I think I'd prefer to  have some sort of `def requires_sync()` in each Machine class such that each backend can decide instead. Otherwise we'll end up forgetting this once we add more backends.

The extra iterations are absolutely neglible IMHO, this thing doesn't support >255 nodes anyways due to the way we assign IPv4 addresses.
