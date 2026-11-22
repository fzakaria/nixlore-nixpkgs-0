From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Sun, 22 Nov 2026 16:12:02 +0000
Message-ID: <569968.c7081890480@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-7081890480
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for working on this (and dealing with upstream's questionable decisions), I haven't dug deep into this but sounds like our options are breaking out of tree hashes or adding workarounds so pnpm is not outdated by months.
Safest option seems to be what you said, adding more versions like `pnpm_12_9`, `pnpm_12_22` and maybe `pnpm_12_latest`, but it adds even more maintenance burden.
For 40 hash mismatches I wouldn't like to ship this breaking change, if it's noticably less, we could accept it. I'll check how many FODs are actually affected.
`fetchPnpmCache` would be nice to get in that would solve most of our problems (at least in theory and not create others), but I don't feel competent for reviewing it and `pnpm-mirror`.
