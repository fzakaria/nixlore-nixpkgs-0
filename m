From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Sat, 27 Dec 2025 00:04:00 +0000
Message-ID: <474456.c3693495475@nixpkgs.nixlore.dev>
In-Reply-To: <474456@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#issuecomment-3693495475
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't reviewed all changes, but some preliminary notes:

- I feel like we really should avoid the `{ ... }@args` pattern. It's complex, difficult to understand for new maintainers, and there's really no good reason to have it when we can just have `luajit` in the list of function inputs.
- Pinning dependencies like `stormlib` to older versions will likely have adverse security consequences.
