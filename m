From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlivePackages.minted: Cannot build LaTeX pdf
Date: Mon, 28 Sep 2026 11:48:00 +0000
Message-ID: <542483.c5869226279@nixpkgs.nixlore.dev>
In-Reply-To: <542483@nixpkgs.nixlore.dev>
References: <542483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542483#issuecomment-5869226279
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, this is the first time I see this issue!

Our/my policy so far has been to NOT update texlivePackages, because fixing one issue is likely to break something else, and that leaves the stable November release in a brittle state.

The best course of action, probably, is to let the Python minted package compile a .tex output with the .sty files, and use `texliveSmall.withPackages (_: [ minted ])` to replace the TeX Live version with the one from the Python package.
