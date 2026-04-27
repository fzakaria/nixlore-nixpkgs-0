From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 27 Apr 2026 20:02:39 +0000
Message-ID: <513348.c4330069546@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4330069546
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing this, @thiagokokada 🙏, and confirming that the proposed patch partially reverts the performance regression.

Note that the proposed patch is merely a combination of upstream changes ([`c10be40a3`](https://cgit.git.savannah.gnu.org/cgit/groff.git/commit/?id=c10be40a3d2ab6223b2d06c60a3ca9fc452bfa47), [`b5ede708b`](b5ede708b92afcb581d0271c92a5863a8264a84a), [`95d2d0a25`](95d2d0a2504e8131a251a9142fd39eca3e453847)) into a single patch that applies to the 1.24.1 sources. These changes will be included in groff 1.25.0.

I think that undoing work that upstream has done in order to keep performance from a previous version is something that nixpkgs should avoid. A more sensible approach in my mind would be to offer more examples and context, so the issue can be addressed by upstream maintainers in a more holistic manner.

What do you think?
