From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.43.0 -> 0.44.1
Date: Mon, 01 Jun 2026 06:09:53 +0000
Message-ID: <525473.c4589997839@nixpkgs.nixlore.dev>
In-Reply-To: <525473@nixpkgs.nixlore.dev>
References: <525473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525473#issuecomment-4589997839
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, should we just drop the hard-coded `ripgrepPath` altogether since the fallback works now?

I'd prefer that approach, it would make the build a lot less brittle. If someone for whatever reason has a dynamically linked `rg` earlier in the detection path they're on their own. (They can still override the derivation.)

That said, it is kind of nice to have `rg` as an implicit dependency, so Gemini could use it even on systems that don't have `rg` on path. But again, that seems like a narrow target audience, so I'm still for removing the hard-coded path.
