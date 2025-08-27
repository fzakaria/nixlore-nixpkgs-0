From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: make RuntimeDirectory instanced
Date: Wed, 27 Aug 2025 14:21:41 +0000
Message-ID: <436857.c3228415123@nixpkgs.nixlore.dev>
In-Reply-To: <436857@nixpkgs.nixlore.dev>
References: <436857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436857#issuecomment-3228415123
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See this example:

That's an excellent way to show the functionality, but... I'm not quite sure how it preserves backwards compat, haha. Let's take an example where a user has configured their Nginx to point to `/run/anubis/anubis-my-instance.sock`. This line in the PR changes it to `/run/anubis/anubis-my-instance/anubis-my-instance.sock`: https://github.com/NixOS/nixpkgs/pull/436857/files#diff-c76c11e72daf9319e6bb9ea02181875ba039cc57371330a131fe3ccd867f36a8L185

So this itself would already break the `/run/anubis/anubis-my-instance.sock`, because now the path is different. `cutRuntimeDirectory` function will turn the new path into `anubis/anubis-my-instance`, but so will my version of RuntimeDirectory, because the systemd service name is `anubis-my-instance.service`, and `%N` trims the suffix, so the RuntimeDirectory would be `anubis/anubis-my-instance`: https://github.com/NixOS/nixpkgs/pull/436857/files#diff-c76c11e72daf9319e6bb9ea02181875ba039cc57371330a131fe3ccd867f36a8L289

Maybe I'm confused? Because, like, I think the breaking change here is changing the `BIND` and `BIND_METRICS` path (which I don't quite know how to avoid, sadly), not the `RuntimePath` change itself.
