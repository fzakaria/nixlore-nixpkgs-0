From: "rgoldberg" <rgoldberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mas: 6.0.1 -> 7.0.0
Date: Fri, 26 Jun 2026 05:23:25 +0000
Message-ID: <530592.c4806608905@nixpkgs.nixlore.dev>
In-Reply-To: <530592@nixpkgs.nixlore.dev>
References: <530592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530592#issuecomment-4806608905
X-GitHub-Login: rgoldberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ottnorml I'm the developer of mas.

Is there any reason why you rewrite the paths to zsh & jq?

zsh is provided by all relevant macOS versions & is protected by SIP; mas uses the version from macOS to avoid any problems from zsh version incompatibilities, aliases, environments, etc.

jq is provided by macOS 15+ (secured by SIP); mas uses jq from macOS if it's there, otherwise using whatever jq is found via the PATH (mas supports macOS 13+; once mas supports only macOS 15+ stating in fall of 2026, it will use only the macOS jq).

If there are any severe problems with the bundled versions, they should become apparent from user complaints, at which time I'd switch to using whatever is found via the PATH.
