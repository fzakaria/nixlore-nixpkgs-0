From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: `nix store optimise` breaks wine
Date: Sat, 20 Sep 2025 17:35:03 +0000
Message-ID: <444543.c3315130529@nixpkgs.nixlore.dev>
In-Reply-To: <444543@nixpkgs.nixlore.dev>
References: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543#issuecomment-3315130529
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Link to the mailing list message on wine-devel: https://list.winehq.org/mailman3/hyperkitty/list/wine-devel@winehq.org/thread/YOWLPQOIO5FMLGO53YI7FCCQHKIB2LPR/

> IMO this is a Wine bug, though Nix devs should be made aware of it. If Wine is going to use identical placeholder files as markers to hold info in the path names, then they can't complain if the identical files are deduped by the file system with the path names intact.

I think file systems dedupe on the block level, so you can have different inodes pointing to the same deduplicated blocks. Here, we have the same inodes for multiple files, which is what is tripping up Wine. The deduplication happens at the wrong level (from Wine's point of view). At least that's my understanding.

> From the description it might be the cause of Wine 'flakiness' on NixOS so I can see how the bug may have existed for a while.

Yeah, this is what I suspect as well; Wine was always a bit iffy for me here and worked best on simple applications. I just used non-system Wine (like Proton) to run games etc which wasn't required for Arch. So while not having it tested yet (my store was optimized, I turned it off for now and am considering building a new derivation of Wine) I changed it and see what happens.
