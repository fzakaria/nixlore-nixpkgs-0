From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: add gettext to build inputs on Darwin
Date: Tue, 08 Dec 2026 15:36:25 +0000
Message-ID: <596410.c7522027756@nixpkgs.nixlore.dev>
In-Reply-To: <596410@nixpkgs.nixlore.dev>
References: <596410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596410#issuecomment-7522027756
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@whispersofthedawn I dug into this a bit more. https://github.com/nixos/nixpkgs/tree/wip-llvm-23 still has fontconfig 2.18.3. `staging` has 2.18.4. So, what is the issue?

It turns out fontconfig needs gettext on Darwin (or at least it does when using GNU libiconv instead of Apple’s, which I’m also testing locally). I’ve updated the PR to add `gettext` instead of defining `HAVE_XLOCALE_H`.
