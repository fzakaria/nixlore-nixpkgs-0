From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ryujinx: remove; ryubing: remove
Date: Mon, 28 Jul 2025 06:12:53 +0000
Message-ID: <425950.c3125684847@nixpkgs.nixlore.dev>
In-Reply-To: <425950@nixpkgs.nixlore.dev>
References: <425950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425950#issuecomment-3125684847
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly, I apologize for setting this PR as open to review without an explanation, contradicting what I said earlier. I'm still keeping this open for review (the implementation of removing these packages) but I'm still am interested in building a consensus before anything and I think having the Nix steering committee also comment on this would be useful in finding a path forward.

After reading what's been posted here: I think the outcome I was fine seeing is:

1. Removal of `ryujinx` with an alias to `ryubing` on grounds of non-maintenance
2. Preventing the source and build of `ryubing` from being cached on grounds of DMCA notices from Nintendo on copies.

Which was my original PR before I changed it to remove both packages since one of my concerns is that we may end up in legal trouble if the derivation code itself could be considered as "trafficking" Ryujinx. The source URL is only obfuscated by a `fetchFromGitLab` invocation and the domain is clearly visible.

From [17 U.S. Code § 1201 2](https://www.law.cornell.edu/uscode/text/17/1201) (emphasis mine)

> No person shall manufacture, import, *offer to the public*, provide, or otherwise *traffic* in any technology, product, service, device, component, or part thereof, that—

Full disclosure, not a lawyer, but we basically have a [link](https://git.ryujinx.app/ryubing/ryujinx/-/releases) to download Ryubing binaries since those are hosted on the GitLab instance's releases page. Providing links to download copyright infringing material (as decided by Nintendo) should also be a concern.

> I don't see why we should act out of fear here.

A healthy dose of fear of Nintendo is warranted, even if Ryubing and Co. are on top of preventing copyright infringement from occurring in their community spaces, they will all pay for the consequences of Yuzu's [settlement](https://storage.courtlistener.com/recap/gov.uscourts.rid.56980/gov.uscourts.rid.56980.11.0.pdf) which was referenced in the DMCA notice for Ryujinx which in my opinion makes this situation different from Dolphin-Emu in my perspective.

> I think it's clear, that we package other things that have the same underlying "legal issues".

If they suffer from DMCA takedowns and a abandoned upstream (ryujinx archive) then they should also be pro-actively dealt with. Also, it would be more helpful if specific derivations were given as examples.

> If you have issues with flathub packages submit an email.

I have sent an email to admins [at] flathub [dot] org requesting the removal of Ryubing. I'll post my message and their response when I receive it if that's valuable to the discussion and I'm given permission to publish the correspondence. 

Edit: 

And as Emilazy pointed out: Yuzu was removed on similar DMCA grounds and now Ryujinx is being removed with even stronger legal threats stemming from Yuzu's settlement. My goal isn't to remove people's access to software but to see that nixpkgs operates in a responsible manner, even if that means capitulating to private corporations with astronomically more capital than us.
