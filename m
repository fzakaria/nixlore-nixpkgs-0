From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nezha-theme-admin: 2.0.4 -> 2.2.4
Date: Tue, 23 Jun 2026 05:17:50 +0000
Message-ID: <533627.c4775835705@nixpkgs.nixlore.dev>
In-Reply-To: <533627@nixpkgs.nixlore.dev>
References: <533627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533627#issuecomment-4775835705
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Regenerating the lockfile directly would cause problems.
> 
> Why?

Upstream's lockfile is missing `resolved` and `integrity` fields. `nix-update --generate-lockfile` doesn't delete the lockfile and regenerate it from scratch, it just runs `npm install --package-lock-only` on the existing one, so npm won't add the missing fields and they stay absent.

By “directly regenerating,” I meant regenerating on top of the existing lockfile without deleting it first.
