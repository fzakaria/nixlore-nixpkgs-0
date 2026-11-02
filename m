From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: move libghostty-vt to a separate output instead of removing it
Date: Mon, 02 Nov 2026 23:46:53 +0000
Message-ID: <581938.r5745050920@nixpkgs.nixlore.dev>
In-Reply-To: <581938@nixpkgs.nixlore.dev>
References: <581938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581938#pullrequestreview-5745050920
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The problem with this is that libghostty-vt currently does not have a stable versioning scheme. Yes, Kwi technically calls for "libghostty-vt v1.4.0", but from our perspective as upstream developers, this doesn't really make sense. We intend to introduce a separate versioning scheme and release cadence for the library soon and binding libghostty-vt to the Ghostty GUI package would fly directly against this.

I'm going to recommend putting off packaging Kwi until at least it and libghostty-vt both mature, since otherwise you'll have to maintain a manual pin to the specific revision of libghostty-vt Kwi is using and maintain that alongside the package. This isn't impossible given that lib-vt already exists within Nixpkgs, but as the library is still being actively worked upon it will be a nightmare to try to reconcile different lib-vt versions in the same repository.
