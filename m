From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Sun, 31 Aug 2025 02:11:32 +0000
Message-ID: <436020.c3239683700@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3239683700
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The removal of `srcRepo` was done because it was a redundant package argument

To be precise, `srcRepo` is not redundant and removing it (as is done by this PR) adds `autoreconfHook` and `texinfo` to `nativeBuildInputs`.

When `src` is release tarballs, `autoreconfHook` and `texinfo` are not needed.  Adding `autoreconfHook` runs an extra hook which is also not needed.

So removing `srcRepo` does change the build process.  Whether the built result is affected is another issue of its own.
