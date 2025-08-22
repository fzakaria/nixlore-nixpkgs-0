From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Fri, 22 Aug 2025 20:50:26 +0000
Message-ID: <435964.rc2294723167@nixpkgs.nixlore.dev>
In-Reply-To: <435964.rc2294682124@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.rc2294682124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2294723167
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

I think the Emacs team then can have their own internal `fetchFromSavannah` equivalent that they use for elisp package generation as you've said here.

I'm not entirely against using Savannah's cgit snapshot feature in this way at all (outside of general savannah stability concerns). I think removing `fetchFromSavannah` usage tree-wide and then re-implementing for this purpose would make the Emacs team's work easier since they don't have to worry about breaking the interface for other package consumers (both in nixpkgs and out of it) anymore and can focus on Emacs' needs.

In short, I think this PR would actually aid in this endeavor since its not a nixpkgs wide fetcher anymore that has to stay backwards compatible.
