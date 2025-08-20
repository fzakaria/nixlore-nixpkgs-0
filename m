From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Wed, 20 Aug 2025 17:29:55 +0000
Message-ID: <429972.c3207407045@nixpkgs.nixlore.dev>
In-Reply-To: <429972@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#issuecomment-3207407045
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.  There are other packages that just `rm -f nix-support/propagated-build-inputs`, which really is the right thing to do in any output that doesn't contain static libraries. Maybe that's the right thing to do here (for now)?

In the long term we can probably revisit this behaviour of pkgsStatic.  We've talked before about encoding absolute paths to libraries in .pc files to create references.  If we ever end up doing that I think we can drop this propagation hack once and for all, but that's a way off for now.
