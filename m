From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: drop, replace with floorp-bin; init at 12.1.4
Date: Fri, 05 Sep 2025 16:24:38 +0000
Message-ID: <439994.c3258949876@nixpkgs.nixlore.dev>
In-Reply-To: <439994@nixpkgs.nixlore.dev>
References: <439994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439994#issuecomment-3258949876
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to do the same for chaotic-nyx, but also found out that deno-only projects cannot really get vendored

There _is_ https://github.com/NixOS/nixpkgs/pull/419255 .. but even with that merged it would be still unfeasible to build at least Floorp from source. They put together a really complicated build flow with 12.x, and we'd basically have to completely NIH and somehow fit it into the Nix model.

Anyway - thanks for the review! I took the liberty to take your jq script and accomodate the darwin universal bundle a bit better (so that we can just directly use it with `stdenv.hostPlatform.system` on the nix side), hope you don't mind :+1:
