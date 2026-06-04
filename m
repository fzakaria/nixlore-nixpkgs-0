From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] simdjson: 4.6.0 -> 4.6.4
Date: Thu, 04 Jun 2026 18:58:57 +0000
Message-ID: <523704.r4430649057@nixpkgs.nixlore.dev>
In-Reply-To: <523704@nixpkgs.nixlore.dev>
References: <523704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523704#pullrequestreview-4430649057
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

this seems *mostly* harmless, and i've built `simdjson` on x86_64-linux and aarch64-linux. there is one piece of potential breakage here in [v4.6.2](https://github.com/simdjson/simdjson/releases/tag/v4.6.2). https://github.com/simdjson/simdjson/issues/2684 describes some fundamentally incorrect code, and was fixed as https://github.com/simdjson/simdjson/pull/2686. as best as i can tell, this wholly replaces that broken api. however, it appears that it was both incorrect and niche, so i don't expect it to cause too much breakage. i've built all of the direct dependents (that i can find with ripgrep, anyway) and they seem to build without issue, so i believe this is mostly likely fine, but maybe it's too much risk for the stable channel. unsure.

revdep builds on x86_64-linux:
- `ada`
- `nodejs`
- `libmamba`
- `ladybird` (with https://github.com/NixOS/nixpkgs/commit/5db64038cbb3872ec078b061c5580db9abcee37d cherry-picked)
- `haskellPackages.hermes-json`

note that this change set also fixes the integer overflow (affecting 32-bit builds mostly) from #520507.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
