From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sun, 24 Aug 2025 01:44:59 +0000
Message-ID: <436020.c3217564669@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3217564669
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, so the determinism issue you mention is about the build result of `emacs`, not about the source tarball itself `emacs.src`.
> 
> > I can drop that as part of the reasoning given for this change
> 
> I think `find . -type f \( -name "*.elc" -o -name "*loaddefs.el" \) -exec rm {} \;` cannot be dropped. Otherwise, we would miss some native compilation `.eln` files. See #170467.

Yeah that can't be dropped and was taken straight from Guix, otherwise, the build would skip them as per the PR you mentioned. This snippet should have been the one used instead of using `fetchFromSavannah` in my opinion. 

> > fetchgit could also work but the resulting source output is ~198 MB in size. The mirror tarball is ~55MB in comparison, the cgit snapshot is ~49 MB and I'm confident the difference is because of the pre-compiled files.
> 
> Isn't the difference is from compression? Please note that pre-compiled `.elc` files exist only in Emacs release tarballs, not in `fetchgit` result.

The difference is from compression and is smaller than using `fetchgit` whose output in the store is nearly 3 times larger. Using tarballs as the source is preferable  over space and performance reasons.
