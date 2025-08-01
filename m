From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Fri, 01 Aug 2025 07:00:22 +0000
Message-ID: <428377.c3143076228@nixpkgs.nixlore.dev>
In-Reply-To: <428377@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#issuecomment-3143076228
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy A hook would need the tag name to be passed as an environment variable. It would be nicer to have a function that produces a finished "git archive"-like store path. You're absolutely right to criticize FOD complexity and I probably shouldn't have made an exception for this.
So how about we split these changes into two derivations:
- A non-FOD derivation that performs the replacements and calls `fetchFromGitHub` (or perhaps `fetchgit`)
- A flag for pure fetching on `fetchFromGitHub`

These could then be created by a single function, to give it a nice interface, e.g. `fetchArchiveFromGitHub`
