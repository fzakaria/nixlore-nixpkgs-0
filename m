From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.13.4 -> 0.14.3
Date: Fri, 01 Aug 2025 10:17:11 +0000
Message-ID: <429825.c3144042323@nixpkgs.nixlore.dev>
In-Reply-To: <429825@nixpkgs.nixlore.dev>
References: <429825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429825#issuecomment-3144042323
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nexusmods-app.tests` is failing with:
> 
> [...]
>
> I assume the error is sandbox related, so we can just disable this test.

I've disabled the test. Discussed with @sewer56 from upstream, it sounds like the test is fetching game info from the nexusmods API.

Apparently, the _next_ update will also fetch some things at build time. I've started experimenting locally with patching that to provide the build with pinned versions of such dependencies. That may allow us to re-enable tests that need the game hashes DB.

Looks like the next update also makes it easier to specify the "build date"; normalising that to the UNIX epoch should make the build more reproducible.
