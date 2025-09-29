From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Mon, 29 Sep 2025 16:44:42 +0000
Message-ID: <435964.c3348019324@nixpkgs.nixlore.dev>
In-Reply-To: <435964@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#issuecomment-3348019324
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin 

Sorry for the later than usual reply (university yay!), I've thought about this on my back burner and I think we can meet halfway if the needs of the emacs team can't be met by `fetchgit`: 

let's rename `fetchFromSavannah` to `fetchSavannahSnapshot` instead and also change the documentation to refer to the fact that it downloads a CGit archive and it's more preferable to use `fetchurl` and a mirror or `fetchgit`

The `fetchFromSavannah` function interface doesn't expose the same options as `fetchFromGit{Hub,Lab,ea}` as those can convert themselves to `fetchgit` if needed. So the name change can help clearly distinguish what the fetcher is expected to do.

However, if it is possible to use `fetchgit` for the Emacs package generation purpose, then we can drop `fetchFromSavannah` entirely. 

> No need to change url on the client side.

In https://lists.gnu.org/archive/html/savannah-users/2025-05/msg00002.html it says (emphasis mine)

> As foreshadowing this is leading to more future changes to manage the
load problems of operating services on the current hostile Internet.
We are aiming at using Divide And Conquer to split services out into a
scaled-out distributed set of servers.  This requires URL name changes
on the client side.  There is no way to avoid it forever.  But for the
moment client side name changes are not yet required.  *It will be
needed at some point however.  You have foreshadowing of this now*.

This may be wrong (as in we don't have to make a client side change on our end), but that was what I was referring to.

Part of my initial motive was considering the infrastructure issues that the Savannah folks have faced in the past and that snapshot generation is an optional feature of CGit that it would be better to remove the savannah fetcher to avoid depending on this if we don't have to (and the aforementioned pr changes have been replacing the savannah fetcher with mirrors and then resorting to `fetchgit` if necessary).
