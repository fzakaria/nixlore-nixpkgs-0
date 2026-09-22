From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Tue, 22 Sep 2026 01:04:24 +0000
Message-ID: <565635.r5273245864@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#pullrequestreview-5273245864
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's one main thing that is entirely wrong here, and a few things that seemed a little off and reasonably in scope for this pr. but overall, the general spirit of the change being made here appears obviously correct: go is fundamentally a cross compiler, so there's little reason for the compiler itself to be dependent on `targetPlatform`.

i refrained from commenting on the rest of the usages of `targetPlatform` or `targetPackages`. we personally think all of them are incorrect and either should be relegated to `buildGoModule` or dropped as obsolete. that's also closer to what we would need to make sure that you can use the same `go` when cross-building any go-using package. but this seems like a reasonably minimal change to make things *correct*, and the rest of these seem resolvable or worthy of more discussion in later changes.
