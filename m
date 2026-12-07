From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: take meta.mainProgram from the compiler, not the wrapper name
Date: Mon, 07 Dec 2026 09:39:52 +0000
Message-ID: <598641.c7477938308@nixpkgs.nixlore.dev>
In-Reply-To: <598641@nixpkgs.nixlore.dev>
References: <598641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598641#issuecomment-7477938308
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you clarify if gnat is therefore broken by your fix, or if it subsequently works through a different mechanism?

It still works, and it never went through the `name` branch.  gnat passes `name = "gnat"` to the unwrapped gcc, not to the wrapper, so it gets `gnat` from `ccName`, which this PR doesn't touch.  It was the same when the condition was added: `gnat12 = wrapCC (gcc12.cc.override { name = "gnat"; ... })`.  `gnat`, `gnat13`, `gnat14` and `gnat15` all evaluate to `gnat` before and after, and the cross gnat to `aarch64-unknown-linux-gnu-gnat`.

> Are you able to keep the other thing working as well?

There's nothing else to keep.  The only callers that pass `name` are the three stdenvs above, and for each of them the branch gives a program that doesn't exist.
