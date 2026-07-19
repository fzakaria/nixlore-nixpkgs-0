From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libertinus: use installFonts
Date: Sun, 19 Jul 2026 21:24:26 +0000
Message-ID: <515634.c5017427952@nixpkgs.nixlore.dev>
In-Reply-To: <515634@nixpkgs.nixlore.dev>
References: <515634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515634#issuecomment-5017427952
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends on the use case! In many cases (and especially for general/modern use nowadays) they are mostly equivalent. However, there are some differences to how hinting and antialiasing are handled especially for working with older rendering systems.

It's kind of the principal of the hook to provide as much as the upstream sources do. If we decide to start limiting that then it's much harder for end users to re-retrieve the ttf if they do want them, than it is to filter them out. 

Same reason as why we install all sorts of type1 and bitmap fonts in the general case, it's not my business which formats people would like to use for what reason, it takes negligible effort to provide them all. The only reason `webfont` output exists at all is because it was contentious for a few people in the old issue(s) and PR that inspired it to be worked on.

I can try to see if there's a way to split them that doesn't give terrible ergonomics (both on a packaging side and end user side) but in general I'd really rather keep things as simple as possible given the choice.
