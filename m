From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: fix tests in Darwin sandbox
Date: Sat, 16 Aug 2025 02:34:00 +0000
Message-ID: <431202.c3193274308@nixpkgs.nixlore.dev>
In-Reply-To: <431202@nixpkgs.nixlore.dev>
References: <431202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431202#issuecomment-3193274308
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it depends – there are some cases where there doesn’t seem to be any good reason not to allow access to something by default (e.g. the OS‐provided fonts, to allow CoreText‐using tests to work), and in that case I think the default sandbox profile should be fixed but that it’s fine to use `sandboxProfile` to work around it in the meantime. However I would like to move in a direction of the macOS sandbox being an actual security/isolation boundary of some sort, and not allowing communication unless we really have to is a sensible part of that. Currently builds can still access the global `/tmp`, but I am hoping we can gradually fix that.

Feel free to ping me on macOS sandbox–related PRs, though my responsiveness is unreliable so no need to block on it.
