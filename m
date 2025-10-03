From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Fri, 03 Oct 2025 20:52:05 +0000
Message-ID: <447536.r3300736194@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#pullrequestreview-3300736194
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still not certain if we want to take this road with types.

If we do, we should split the various fixes outside of lib/ into a seperate pr.
The reason we ask for this is that we want lib changes to be properly isolated and tested with backwards compatibility, and release notes in case of important changes.

apart from that my biggest questions are:

- Do we want to use an overlay system for types?
- If yes: we should reduce the complexity of "makeExtensibleOptionType"
- I somehow feel this is mostly problematic due to a different architecture problem of the module system, where it constantly recreates the same type over again. Maybe we should look into the solution space to avoid those recreations as well. That would also come with performance gains.

- This PR seems to have minor impacts on performance. (Not tested with a full blown nixos closure yet)
