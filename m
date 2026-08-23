From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] continuwuity: 26.7.3 -> 26.8.1
Date: Sun, 23 Aug 2026 22:53:14 +0000
Message-ID: <555570.c5388927318@nixpkgs.nixlore.dev>
In-Reply-To: <555570@nixpkgs.nixlore.dev>
References: <555570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555570#issuecomment-5388927318
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I tried this out just now and it is probably not happening. 0.5.10 still uses a relatively old version of the now unmaintained Ruma fork by Continuwuity ([Ruwuma](https://forgejo.ellis.link/continuwuation/ruwuma)), as they now moved back to just using Ruma from upstream. That migration was [a huge PR](https://forgejo.ellis.link/continuwuation/continuwuity/pulls/1656) (almost 14K LOC) that is close to impossible to hack into 0.5.10. In this particular version of the Ruma fork, types like `UserPowerLevel` and the `ruma::room_version_rules` crate do not exist, `RoomPowerLevelsEventContent`s constructor does not match up, we would have to hack room authorization into `state_res::room_version::RoomVersion`, the list goes on essentially.
