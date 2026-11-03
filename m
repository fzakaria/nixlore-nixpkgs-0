From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Tue, 03 Nov 2026 22:07:13 +0000
Message-ID: <565635.c6616610423@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6616610423
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed another commit that effectively puts that back to how it was before this PR. I considered just moving the effect of that variable directly into `buildGoModule`, and indeed it seems like that should be doable given it's very hard for out-of-tree users to hit this case (as mentioned above), but I had a mildly hard time convincing myself it would work correctly. I don't love this solution, but I'd prefer to keep this PR slightly simpler as an intermediate step rather than add another thing to account for in merging.

I will come back to this later, maybe as part of the PIE efforts (which is where I originally found this failure).
