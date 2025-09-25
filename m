From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon-control-center & cinnamon-settings-daemon: remove xklavier dep.
Date: Thu, 25 Sep 2025 13:30:06 +0000
Message-ID: <446001.c3334066984@nixpkgs.nixlore.dev>
In-Reply-To: <446001@nixpkgs.nixlore.dev>
References: <446001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446001#issuecomment-3334066984
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:wave: Hi, here are my findings on this matter:

- `cinnamon-{control-center,settings-daemon}` still build on this PR because `libgnomekbd` propagates `libxklavier`, so this PR does not actually remove `libxklavier` from both packages' closure.
- `libxklavier` is still a direct dependency of both packages in Cinnamon 6.4.x. But in next release this will no longer be the case: https://github.com/linuxmint/cinnamon-control-center/commit/9881cf7dc6c722a75344a1b42d951759d60e67b6, https://github.com/linuxmint/cinnamon-settings-daemon/commit/a2a6017bd1c7206be651a9f1d99e6fbd4aca3b78, but these commits are landed together with e.g. https://github.com/linuxmint/cinnamon/commit/5fd5748988a1a3a4f9fcf00236848da781dd1ddb which is a major work that makes me uncomfortable to backport in advance.

I will expect Cinnamon 6.6 to be released in Nov/Dec this year. I will leave the issue (https://github.com/NixOS/nixpkgs/issues/445996) open but I think I will take care of the dependency changes when I do the 6.6 bump.
