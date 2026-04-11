From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: switch to binary distribution from GCS
Date: Sat, 11 Apr 2026 13:56:13 +0000
Message-ID: <506671.c4229541096@nixpkgs.nixlore.dev>
In-Reply-To: <506671@nixpkgs.nixlore.dev>
References: <506671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506671#issuecomment-4229541096
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @CristianCapsuna, thanks for the PR!

A couple of things though:

- The npm registry still works (as of now). @anthropic-ai/claude-code is at 2.1.101, and we've been updating without problems (#507800 landed 2.1.97 last week).
  Having said that I recall that anthropic did announce that the npm package is not the favored way.
- `claude-code-bin` already does the GCS binary approach and works with autoPatchelfHook + dontStrip = true. **Stripping** is what breaks Bun SEA offsets, not the patching AFAIK. It also does pin versions via a
  committed manifest.json too, so reproducibility should be fine.
- Also some regressions in your package: the maintainers list got cleared, ripgrep is missing from PATH.

If people want claude-code to point to the binary distro long-term, I think that's a smaller separate PR (alias or similar) rather than a rewrite. I don't have a strong opinion on that part though.
