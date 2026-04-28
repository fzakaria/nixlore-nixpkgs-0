From: "jjsuperpower" <jjsuperpower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 28 Apr 2026 02:29:25 +0000
Message-ID: <479368.c4331937514@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4331937514
X-GitHub-Login: jjsuperpower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured I pop my head back in this PR again as I was mentioned earlier. Let me preface this by saying I am more than happy to help contribute where it would be helpful, and I am not here to push an agenda. 

> ...but why would we even want a package for hytale in nixpkgs?

Same reason as most other packages - convenience. 

> FWIW you could use [nix-flatpak](https://github.com/gmodena/nix-flatpak) for that

Not a bad idea, but last time I tried to run the flatpak (which I will admit is a while ago) I was not successful. IMO Flatpak seems to be more of stop gap measure than a complete solution when it comes to nix.

> I can see the runtime method kind of working but not sure how it would accepted by committers as it's kind of against the point of nixpkgs.

I'd actually argue this actually a good use case for nixpkgs. I agree with many people above that it is much more reproducible and true to nix to download the launcher at build time as a FOD. But due to how the Hytale launcher works, this approach requires frequent updates to the FOD hash. An independent repo with auto updates like what @JPyke3 did for his [flake](https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3746787785) works well, but this is not feasible for nixpkgs. In this context, what nixpkgs is great for is convenience. I think it would be good to at least have the option of `nix-shell -p hytale-launcher`, like with steam. 

Yes downloading the launcher at runtime is a solution that has technical dept. But I would still argue that a working solution with technical dept is better than a perfect solution that doesn't work. 

Now what I would love to see the nix-hytale community focus on is the ability to set up a modded hytale server using a nix config/flake. Though that is probably out of scope for this discussion.

So now that I've stepped in it, my ego has requested protection against another round of downvote-mageddon /s. 
*I twirl my mustache*

Please emote 👍 if you think that `Windows > NixOS`, please emote 👎 otherwise. There, my ego can now ignore the negative feedback :)
