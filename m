From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] treewide: python3Packages fix mismatched hashes
Date: Tue, 16 Dec 2025 18:12:54 +0000
Message-ID: <471221.c3661805384@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221#issuecomment-3661805384
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the response -- this is super helpful! 

> When the hash attribute in the fetchers is empty or equal to fakehash, it disables HTTPS, so directly using the hash it spits out as the new one isn't very good, as you are vulnerable to MITM.

I had no idea nix disabled https when using fakehash. TIL! One other thing worth noting is that I did not use `hash = ""` or `hash = lib.fakeHash`. Rather, I just fetched with the existing hash and `substituters = ""` on nixpkgs commit https://github.com/NixOS/nixpkgs/commit/363408f72e48ac11bad96f704929046e83fa6cb2 with no changes (as in the `nix-build` command above) . Does it still disable https in this case? (I can also go read the nix the code too to find out)

In the case of ending up with http usage: 😬 is there a better way to do this? Are the `nix-prefetch-* scripts a more secure choice? (Again, I should/wil go read the code)

For (2) and (3), how would I distinguish between this case and a source that returns a 404? I ended up with a lot of `curl: (22) The requested URL returned error: 404`, which I figured meant the site had been moved or blocked.

> So the question is, why are all these hashes mismatched?

If I had to guess -- (1) happens a lot by remaking the release on $HOSTING_SITE. This seems to be a relatively common problem (just scrolling through the pages here https://github.com/NixOS/nixpkgs/pulls?q=hash+mismatch), even though morally speaking it shouldn't be because like you said the data *should* be immutable.

It's worth saying that I ran this through a bunch of other pkgsets. They all much less of this issue of mismatched hashes. In particular:

- haskellPackages had 0 mismatched hashes
-  ocamlPackages has 1 mismatched hash
-  luaPackages had 1 mismatched hash
- RocqPackages had 0 mismatched hashes
- PerlPackages had 0 mismatched hashes
- I'm halfway through the top level pkg set and there's only 89 mismatched hashes so far. 

For some reason pythonPackages seems to have a lot.

>  Blindly changing the hashes without investigating why each of hashes changed is not very good imo

+1. Would it be better if I was able to pin which reason the hash changed?

Imagine if it's case (1): I can get the new source, and diff it with the source cached by cache.nixos.org, and manually look through the changes. What would be acceptable at that point? If the diffs are the same or mildly different, then I could probably give a thumbs up? At that point, if the diffs are similar, I can conclude that case (1) *probably* happened. I'm not sure that I could say for certain beyond that... WDYT?

If it's case (2) or (3), then I should not have been able to fetch the source. But if I am, then I assume the diff would be garbage and I could flag the package for removal?

If I've been MITM-ed, then I'm not sure what to do.

If I am able to confirm that I haven't been MITM-ed and the hashes are indeed wrong, then leaving the packages as they are is likely suboptimal since they can't be built anymore due to the changed source. At minimum maybe a warning or note might make sense? WDYT?
