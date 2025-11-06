From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Thu, 06 Nov 2025 19:44:06 +0000
Message-ID: <443046.c3499113009@nixpkgs.nixlore.dev>
In-Reply-To: <443046@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#issuecomment-3499113009
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two packages change in a meaningful way right now:
- sunvox is removed, because our ast-grep approach of prepending `platforms = ... platforms ...` with `lib` fails here - `platforms` is defined in the package file itself :facepalm: 
- anystyle-cli is changed, because it refers to the current directly in its entirety elsewhere, so that's fine.

We will need to fix that ast-grep thing. But given that such patterns exist... I'm now not confident enough anymore to merge this without a diff of meta before/after. There could be other similar things.
