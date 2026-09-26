From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: can't run actions that contain hashFiles() function
Date: Sat, 26 Sep 2026 20:17:44 +0000
Message-ID: <566909.c5849542824@nixpkgs.nixlore.dev>
In-Reply-To: <566909@nixpkgs.nixlore.dev>
References: <566909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566909#issuecomment-5849542824
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding marking the package broken, this issue is subtle, because the runner works, it will only fail if you use one of built-in functions that still require node20. I'm currently aware of `hashFiles()` as that's what's throwing this error, but there probably others.

So if somebody is never using those functions things might continue to work.

Is there some kind of workaround I could use? I tried to unblock node20, but it failed to build.
