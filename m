From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix overflowing `fromHexString` tests and example
Date: Thu, 14 Aug 2025 20:04:52 +0000
Message-ID: <433710.c3189728351@nixpkgs.nixlore.dev>
In-Reply-To: <433710@nixpkgs.nixlore.dev>
References: <433710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433710#issuecomment-3189728351
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve fixed that and added some more tests for some really bad behaviour of this function.

@woojiq @Janik-Haag I think it is unfortunate that this was merged as part of https://github.com/NixOS/nixpkgs/pull/318712, despite the PR it was cherry‐picked from having [a blocking review](https://github.com/NixOS/nixpkgs/pull/266705#pullrequestreview-1726432295) from @infinisil from half a year prior pointing out serious problems with this function. If those had been addressed this wouldn’t be blocking correctness fixes in Nix implementations and an update of our toml11 package, and we wouldn’t have shipped behaviour like `lib.fromHexString "1\nwhoops = {}" == 1` as public API in two Nixpkgs releases. Not sure what to do now. I lean towards deprecating the function for eventual removal; its name is inconsistent with other functions like `lib.toIntBase10`, we would have to make breaking changes anyway to give it reasonable behaviour, and its only in‐tree user restricts the format much more heavily and could have this implementation inlined at no real cost.
