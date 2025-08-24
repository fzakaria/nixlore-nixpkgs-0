From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sun, 24 Aug 2025 00:54:49 +0000
Message-ID: <436020.c3217514879@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3217514879
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so the determinism issue you mention is about the build result of `emacs`, not about the source tarball itself `emacs.src`.

> I can drop that as part of the reasoning given for this change

I think `find . -type f \( -name "*.elc" -o -name "*loaddefs.el" \) -exec rm {} \;` cannot be dropped.  Otherwise, we would miss some native compilation `.eln` files. See #170467.

> fetchgit could also work but the resulting source output is ~198 MB in size. The mirror tarball is ~55MB in comparison, the cgit snapshot is ~49 MB and I'm confident the difference is because of the pre-compiled files.

Isn't the difference is from compression?  Please note that pre-compiled `.elc` files exist only in Emacs release tarballs, not in `fetchgit`/`fetchFromSavannah` result.

edit:
I mean the large size of the fetchgit result is due to no compression.

The size diff between release tarballs and fetchFromSavannah is from added files and maybe also different compression methods.
