From: "bptato" <bptato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chawan: 0.2.2 -> 0.3.0
Date: Sun, 23 Nov 2025 19:30:44 +0000
Message-ID: <464253.c3568264909@nixpkgs.nixlore.dev>
In-Reply-To: <464253@nixpkgs.nixlore.dev>
References: <464253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464253#issuecomment-3568264909
X-GitHub-Login: bptato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for checking.

> `mancha -k perl` still shows the error message reported in #346082.

It may be an artifact of `postInstall` hardcoding mandoc:

https://github.com/NixOS/nixpkgs/blob/744e0472acbd8d225ca61cd084a483b00cfebb66/pkgs/by-name/ch/chawan/package.nix#L56

Can you please try removing that too to see if it makes a difference?

> Should ncurses and zlib be dropped from buildInputs?

Sorry, I wasn't very clear in my last comment.  The exact dependency list right now:

* as you correctly figured, ncurses and zlib are both gone.
* curlMinimal shouldn't be necessary since I [replaced](https://git.sr.ht/~bptato/chawan/commit/fa4d825bb6c678653ddb675bd511d53a52df934f) curl with a custom HTTP backend (curl was getting blocked on some sites). EDIT: oh, but then you may need OpenSSL...  EDIT 2: ...and libssh2 too.
* generated manpages are now included in the repository, so "manpage" in `buildFlags` is unnecessary, together with the "pandoc" dependency.
