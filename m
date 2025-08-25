From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate usages of `nix hash` to `nix-hash`
Date: Mon, 25 Aug 2025 06:37:28 +0000
Message-ID: <436570.c3219017658@nixpkgs.nixlore.dev>
In-Reply-To: <436570@nixpkgs.nixlore.dev>
References: <436570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436570#issuecomment-3219017658
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my take on this:
- First of all, we should absolutely make sure to support both Lix and Nix.
- Then, we should 100% put in sri hashes. That's consistent with what you get on stderr when you put in a fake hash, and we need that consistency for our users to not be confused about whether they have the right hash or not.
- `minfeatures` is only related, but this is not a case to be covered by it. minfeatures is concerned about the ability to evaluate Nixpkgs, while the issue here is more about which Lix/Nix you need to be able to *develop* for Nixpkgs. Those can and probably should be two distinct things.
- We don't need to concern ourselves with "upgrade paths" like in the minfeatures discussion. It would be enough to support recent Lix/Nix versions. Imho, that roughly means "everything that is in nixpkgs-unstable"? We don't need to look at the stable branch, imho.
- I'm not too concerned about things being deprecated. If they still work, we can use them. We can deal with things being removed when they are - these update scripts are not going to break Nixpkgs as a whole, so there is little risk involved.
- I'm not too concerned about "forgetting to add flags". This is just a case of "we gotta do it everywhere consistently, and then people will start copy&pasting the right stuff". Alternatively, we could write a wrapper script around these parts to be used everywhere. I'm sure.. there are already some update script related helpers that deal with hashes (?). GIven that we are only looking at ~10 changes here, this *probably* has been solved differently already.
