From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: remove dash from closure if autologinOnce is disabled
Date: Wed, 12 Aug 2026 09:13:41 +0000
Message-ID: <550137.c5264737389@nixpkgs.nixlore.dev>
In-Reply-To: <550137@nixpkgs.nixlore.dev>
References: <550137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550137#issuecomment-5264737389
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have two opinions here:

1. We should consistently use a single shell for these kind of internal (i.e. non-interactive, non-user-facing) use cases. Since we use bash everywhere else, this should also use bash. Pulling in another shell doesn't make any sense IMO.
2. The bashless profile has some independent right to exist. I see two use cases for removing interpreters:
    - Interactive workstation: you want a system with a user facing shell (e.g. fish or zsh) but don't want all the internal bash glue -> `bashless` profile
    -  Non-interactive appliance: you want no interpreter at all because no user is ever supposed to interactively log in -> `interpreterless` profile

In summary:

- Replace dash here with bash
- Add a separate `interpreterless` profile for the second use case (don't do it in this PR).
