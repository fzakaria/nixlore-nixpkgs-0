From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snowflake-connector-python: 4.3.0 -> 4.8.1
Date: Fri, 06 Nov 2026 09:11:22 +0000
Message-ID: <545397.c6681359348@nixpkgs.nixlore.dev>
In-Reply-To: <545397@nixpkgs.nixlore.dev>
References: <545397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545397#issuecomment-6681359348
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure how surgical a bump can really be. In principle, I am for disabling those tests due to preview nature of the feature.

It's not a big deal, feel free to disable them.

> 2\. Go straight to 4.8.1. Rebase, remove aio tests, bump, fix `nixpkgs-review`. Not sure if the things I highlighted above complicate the backport.

Generally sounds good to me.

- Python 3.10 doesn't matter much for us. `python310Packages` is not a thing anymore.
- The other changes you highlighted seem security-relevant, so I'd argue that's fine, even if slightly breaking.

I'm a little worried about the recent snowflake-cli updates though as recent minor versions carry quite a few breaking changes. How compatible are snowflake-cli versions with ~~older~~ different snowflake-connector-python versions? Upstream seems to pin almost every dependency.
