From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.136.0 -> 1.137.3
Date: Sat, 02 Aug 2025 16:03:03 +0000
Message-ID: <430306.c3146584046@nixpkgs.nixlore.dev>
In-Reply-To: <430306@nixpkgs.nixlore.dev>
References: <430306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430306#issuecomment-3146584046
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may make sense to handle it similarly as nextcloud with a "state version" variable. But since immich is not breaking with each version, with ranges of versions for each state.

The state is simply an integer. Whenever immich gets a non-breaking update, the version corresponding to the latest state is simply incremented. Whenever there is a breaking update, then the version assigned to the current state number is frozen instead, and a new state number is added with the breaking immich version.

The user then increments the state version one by one, and is not allowed to skip any state version without starting immich in between.

I hope this makes a bit of sense.
