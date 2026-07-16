From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Thu, 16 Jul 2026 16:00:06 +0000
Message-ID: <516682.r4715240379@nixpkgs.nixlore.dev>
In-Reply-To: <516682@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#pullrequestreview-4715240379
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I see it, there are three ways to go about this:

1. Break, don't backport. What this PR is currently doing, more or less. Drop the alias because it's superfluous, `logseq` always tracks the main release. `logseq_2` becomes `logseq`. Add an entry to the release notes.
2. Don't break, backport to 26.05.
    1. Keep `logseq_2`. Alias `logseq` to `logseq-og` with a warning that the alias will be updated to `logseq_2` in MM.YY future release. Do that in MM.YY, and add an entry to the release notes. Or,
    2. Name the packages something more descriptive like `logseq-md` and `logseq-db` (already established colloquial names). Alias `logseq` to `logseq-md` with a warning that the alias will be removed in MM.YY future release. Do that in MM.YY, no release note needed.
