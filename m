From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 18:05:11 +0000
Message-ID: <511524.c4624854588@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4624854588
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [files will be deduplicated between mathlib__archive and mathlib for people with store optimization on](https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4622770860) — @collares

I am genuinely unsure how the deduplication would work here — could you clarify? In both approaches `mathlib__archive` and `mathlib` contain different file formats (compressed vs unpacked), so there would not seem to be anything to deduplicate between them.

My thinking is that upstream always decompresses ltars onto storage — the zstd compression is purely a transport mechanism, not a storage format, so upstream does not really ship the ltars per se. Individual file compression also feels a bit obscuring/redundant when we always ship the entire output anyway. It feels cleaner to just compress the whole underlying derivation, but I understand the appeal of matching the upstream distribution aesthetics.

I will benchmark the compression time tradeoffs later today.
