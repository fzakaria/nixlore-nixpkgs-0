From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] git: 2.55.0 -> 2.56.0
Date: Tue, 06 Oct 2026 08:46:14 +0000
Message-ID: <567961.c6012697059@nixpkgs.nixlore.dev>
In-Reply-To: <567961@nixpkgs.nixlore.dev>
References: <567961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567961#issuecomment-6012697059
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron having just reviewed them, your commits all look good, but ideally I'd have liked a chance to review them before they were merged.
  
> I also dropped https://github.com/NixOS/nixpkgs/commit/8becdafb1d1eac5773fc65af32405adc4129cb4f (git: provide curl-config in nativeBuildInputs). It isn't needed: the existing ac_cv_prog_CURL_CONFIG configure flag already points at the right curl-config. Curious what needed it.
  
There were two motivations here (and I erroneously only mentioned one of them in the commit message):
  
1. I didn't like using the slightly obscure configure flag when `nativeBuildInputs` is a much clearer and well-established pattern across Nixpkgs.
2. The configure flag only works because we're building from Git release tarballs, which include a pre-generated `configure` file. Building from the unmodified Git source code (e.g. `src = fetchFromGitHub { owner = "gitster"; repo = "git"; ... }`) fails with errors like "undefined reference to \`curl\_easy\_setopt'" without also having that change. So it's not necessary for Nixpkgs itself (at least as long as we keep building from the release tarballs) but it makes it easier for downstream users to override the Git package to, say, build from Git's "next" branch.

Given that, I'll reintroduce that commit in a new PR so we can discuss it more thoroughly there :)
