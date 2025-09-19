From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Add package version tests to integration tests
Date: Fri, 19 Sep 2025 08:10:24 +0000
Message-ID: <443216.c3311107557@nixpkgs.nixlore.dev>
In-Reply-To: <443216@nixpkgs.nixlore.dev>
References: <443216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443216#issuecomment-3311107557
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is scenarios in which this breaks. It just broke for me yesterday: The git merge between https://github.com/NixOS/nixpkgs/pull/442587 and https://github.com/NixOS/nixpkgs/pull/427968 will not report conflicts around the version field, yet it would fail to actually bump the version of systemd. However, because the hash would be bumped, in case of a cached source systemd would still *build* with the new source. And this test would catch that error, i believe/hope.
That said, we do have `(lib.mesonOption "version-tag" finalAttrs.version)`, so we might be compiling in what we have anyways. Would need to do some more testing on this.
