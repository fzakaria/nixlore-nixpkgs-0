From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Sun, 04 Oct 2026 23:21:45 +0000
Message-ID: <563416.c5985541818@nixpkgs.nixlore.dev>
In-Reply-To: <563416@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#issuecomment-5985541818
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry, but I have lost the thread on why this is useful, though. In order to run these tests, you need a linux builder. Why not just run the tests on that very linux builder? Is it because the Linux builder might not be as beefy? Is it because you're hoping to set up interactive running in the future and that'll be better for debugging?

It's probably a good question, since I hear it a lot! :D

There are a few reasons, giving just a few:

- NixOS tests on macOS are a supported and [documented](https://nixos.org/manual/nixos/stable/#sec-running-nixos-tests-requirements) feature;
- you may want to run an interactive debugger on your primary machine (which may be macOS) - and in some corporate environments that's the only option you may have, for better or worse;
- your linux builder may be not as beefy;
- your linux builder may be not configured for `uid-range`.

There may be more but that's what immediately came to my mind.
