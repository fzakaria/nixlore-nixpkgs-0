From: "ben-krieger" <ben-krieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.9.0 -> 25.11.0
Date: Fri, 03 Oct 2025 03:55:33 +0000
Message-ID: <448102.c3364161455@nixpkgs.nixlore.dev>
In-Reply-To: <448102@nixpkgs.nixlore.dev>
References: <448102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448102#issuecomment-3364161455
X-GitHub-Login: ben-krieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was testing this PR out and found that it works as expected, but the server version is "N/A" in settings.

This seems to be the case for prior releases in nixpkgs as well.

`GET /info` returns `{"build":{}}` and `GET /mode` returns `development`.

For the mode, I think `makeWrapper` needs `--set NODE_ENV production` added.

However, for the build info, I think it's searching for a `package.json` file and I'm not sure if the wrapper is causing it to not find it.

EDIT: The `installPhase` seems to comment on why the package.json of sync-server is explicitly excluded. Or maybe this is why the package.json of desktop-client is explicitly included?

> \# sync-server uses package.json to determine path to web ui.
