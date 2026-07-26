From: "sophiebsw" <sophiebsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Sun, 26 Jul 2026 04:00:21 +0000
Message-ID: <544831.c5081907348@nixpkgs.nixlore.dev>
In-Reply-To: <544831@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#issuecomment-5081907348
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I think there was some miscommunication/poor phrasing on my part. I understand the issues you raised and probably should've been clearer in my responses.

When I brought up the existing implementation I wasn't trying to imply it worked as is. I didn't realize you meant your response as accepting the offer, I thought you were just pointing out the issue. I do disagree with making discord-fhs a separate package, though I understand why you proposed that. Given that it's not really a user-facing implementation change, I don't feel like adding a separate package accomplishes much beyond postponing the decision.

However, I would be in support of preserving the existing implementation with something like a package argument (i.e. `useFHSEnv = false` on Linux could make `unwrapped` be a derivation using autopatchelf instead). That way it would preserve the option of having a non-FHSEnv derivation for people who want it, but everyone else by default would get the FHSEnv with working Krisp.

To be clear, I do personally see it as a bug given that it is an expected Discord feature that is not available, and one that people have wanted working for some time. Even if it isn't a packaging mistake per se, the fact is that the current implementation does lack a feature due to falling afoul of a deliberate check left in by Discord (and arguably could violate its ToS, though I'm not sure that matters). I read your issue before I made this PR, and I understand that there are multiple avenues to solve this but you yourself pointed out the problems with the other approach (fragility and potentially violating ToS).

I guess my lean is to update the discord package to use buildFHSEnv (after fixing the Darwin issue you raised), and offer a package argument to give the option to preserve the existing implementation. I do not think splitting it off into a separate package should be necessary unless there are meaningful tradeoffs to this approach.
