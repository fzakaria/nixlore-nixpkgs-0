From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grafana: 13.1.6 -> 13.2.3
Date: Wed, 21 Oct 2026 15:37:18 +0000
Message-ID: <569875.c6319919075@nixpkgs.nixlore.dev>
In-Reply-To: <569875@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875#issuecomment-6319919075
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not as simple unfortunately:

* We can't set apps as default as we'd break everyone who doesn't use declarative apps. Remember that the list being empty turns off the entire feature.
* This also rules out `apply = ...` on the option since declarativePlugins would again appear non-empty.
* We could add this list to `declarativePlugins` in-code if `declarativePlugins != []`, but then we'd break the use-case of applying patches to these apps which is another strength of Nix, that it's easy to patch individual parts of your system relatively easily.

I'm sorry for the frustration, I tried to make it discoverable at least, that's what e.g. https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/148 is for.
