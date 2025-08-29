From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: replace `fetchFromSavannah` with mirror; adjust build
Date: Fri, 29 Aug 2025 14:03:29 +0000
Message-ID: <436020.c3237151040@nixpkgs.nixlore.dev>
In-Reply-To: <436020@nixpkgs.nixlore.dev>
References: <436020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436020#issuecomment-3237151040
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is unfortunate and not my intention with any of these changes. I did note that downstreams could be negatively affected by this change but didn't realize the extent in which emacs-overlay was entwined with nixpkgs (which is why I opted for not removing the savannah fetcher codepath and just placed it behind a warning but now I realize the Emacs derivation itself was an interface).

The removal of `srcRepo` was done because it was a redundant package argument considering it's ideal to remove the `.git` portion of the source in the fetch phase and not in any of the package build phases. Though in the future I'll make sure to note removing named package arguments as a breaking change.

edit: 

I also agree with the idea that nixpkgs downstream consumers shouldn't expect package API (as in the derivation) compatibility especially when tracking the unstable branch of nixpkgs. Users that want this promise should use the stable branches of nixpkgs. Downstream nix projects should ideally maintain a stable and unstable edition of their projects or make it clear which nixpkgs they track.
