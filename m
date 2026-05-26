From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: 4.39.19 -> 4.39.20
Date: Tue, 26 May 2026 16:11:37 +0000
Message-ID: <524462.c4546029097@nixpkgs.nixlore.dev>
In-Reply-To: <524462@nixpkgs.nixlore.dev>
References: <524462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524462#issuecomment-4546029097
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!

> I have no idea what is causing the darwin build failures, but FWIW they are already happening on Hydra: https://hydra.nixos.org/build/330331636

Yeah, that's weird.
There's a lot of `(node:15703) Warning: File descriptor 32 [open/closed] [...]` in the logs and an `Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.`
These are different from the previous darwin fails that were happening a while ago (#452392).

Not sure what is the cause, but seems like it broke when nothing changed in the authelia files, so probably something unrelated.
And since this contains security fixes, I am on the side of merging this quickly.
