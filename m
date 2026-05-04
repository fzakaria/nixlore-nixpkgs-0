From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: add patch reverting problematic commit from upstream
Date: Mon, 04 May 2026 21:28:21 +0000
Message-ID: <514839.c4374613188@nixpkgs.nixlore.dev>
In-Reply-To: <514839@nixpkgs.nixlore.dev>
References: <514839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514839#issuecomment-4374613188
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given the state of things is currently so bad (`groff -Tascii -Wall -man configuration.nix.5` takes _over a minute_ for me on unstable at the moment, more than a 30x regression), could we take the pragmatic approach of merging this for now, and thinking about a better solution later?

That is also my opinion here, but since there is pushback from @afh I went up and decided to switch to mandoc. I just got a PR merged in Home-Manager (https://github.com/nix-community/home-manager/pull/9216) that should makes this switch easier (NixOS alread had support for mandoc in form of `programs.man.mandoc`).

I really don't care too much about this issue anymore since I already did the switch. But yes, I still think this is relevant and this is the proper fix, since as I said even with #514498 the situation is still worse than this PR.

To be clear, at least with #514498 the times to render `man 5 configuration.nix` goes to something more acceptable (like 2 or 3 seconds to render in my desktop machine), but considering it used to be instantaneous before or with this PR, this is why I think this is the proper solution.
