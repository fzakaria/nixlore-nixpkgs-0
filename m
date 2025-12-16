From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] treewide: python3Packages fix mismatched hashes
Date: Tue, 16 Dec 2025 17:45:25 +0000
Message-ID: <471221.c3661702136@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221#issuecomment-3661702136
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main thing is that it is a bit sketchy to directly change to the mismatched hash.

When the `hash` attribute in the fetchers is empty or equal to `fakehash`, it disables HTTPS, so directly using the hash it spits out as the new one isn't very good, as you are vulnerable to MITM. 

Also, since all hashes in Nixpkgs are TOFU, the maintainers most likely trust this hash. Blindly changing the hashes without investigating why each of hashes changed is not very good imo. Usually hashes change for a few reasons:

1. The same tag was used for a different commit
That's not very good and we want to know when packages do that

2. You live somewhere (like the UK) where certain sites are blocked
That's not good either because now you are just fetching some junk and Hydra will not fetch that.

3. The site doesn't exist anymore
Same as above

So the question is, why are all these hashes mismatched? For a given version, this should NEVER happen since the URLs should point towards immutable data.
