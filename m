From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sun, 24 Aug 2025 00:45:22 +0000
Message-ID: <436020.c3217511006@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3217511006
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> As for determinism issues, apparently the unchanged savannah package still flags a determinism problem (building with --check/--rebuild).  

> I also don't understand what this sentence means. Please elaborate.

It comes from the `--rebuild` flag in `nix build` which states:

> Rebuild an already built package and compare the result to the existing store paths.

I mentioned this because mirrors can introduce determinism issues like the pre-compiled lisp files that have to be removed. I don't fully understand this and this could be an issue only on my end so I can drop that as part of the reasoning given for this change.
 ***
 
One benefit of using a mirror is that the fetched source is smaller in size and that users can rely on mirrors rather than having to connect to savannah itself. `fetchgit` could also work but the resulting source output is  ~198 MB in size. The mirror tarball is ~55MB in comparison, the cgit snapshot is ~49 MB and I'm confident the difference is because of the pre-compiled files.
