From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Sat, 21 Nov 2026 11:59:12 +0000
Message-ID: <498938.c7062250116@nixpkgs.nixlore.dev>
In-Reply-To: <498938@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#issuecomment-7062250116
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in terms of functionality this PR is good to go (with the successful testing by @ethancedwards8), but there may still be issues regarding the implementation style.

Personally I'd also like to move towards deprecating and eventually removing the use of `$contentPath` in the `check` (we could add a `warn` if `check` contains `contentPath`? - it looks like this functionality is not used in nixpkgs currently).

And, probably more contentious, deprecating and eventually removing the dual use of `content` as either a string or a path.
