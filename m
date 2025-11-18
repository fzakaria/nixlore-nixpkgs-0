From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lima: 1.2.2 -> 2.0.3
Date: Tue, 18 Nov 2025 02:03:58 +0000
Message-ID: <461178.c3544698048@nixpkgs.nixlore.dev>
In-Reply-To: <461178@nixpkgs.nixlore.dev>
References: <461178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461178#issuecomment-3544698048
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for sharing it with me! I didn't know the lima EOL schedule.

I also do not know much about the rules for evaluating backports on a case-by-case basis.
However, only considering the documentation, I understand we should set `meta.knownVulnerabilities` in stable channels for EOL cases.
It will be similar to https://github.com/NixOS/nixpkgs/pull/459225. (Electron did similar update: `https://github.com/NixOS/nixpkgs/pull/442413`)

https://github.com/NixOS/nixpkgs/blob/01eac30c19bee219151cbe613a95908637a22e98/CONTRIBUTING.md?plain=1#L471-L490

Personally, including lima 2.x in the 25.11 channel seems reasonable to me at this release timing.

I don't know how strong the merge restrictions are in the release workflow. Which option is the most reasonable?

* We should keep lima 1.x in release-25.11 and mark it as insecure once EOL comes.
* We can merge this PR immediately, even though it is under merge restriction.
* We can't merge this PR until the merge restriction is unlocked, but we can backport lima 2.x into release-25.11.

I am not able to merge this PR myself. I will remove the draft state and wait for feedback from nixpkgs committers.
