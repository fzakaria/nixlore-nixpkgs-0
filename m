From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Sat, 16 May 2026 21:42:29 +0000
Message-ID: <520061.c4468261615@nixpkgs.nixlore.dev>
In-Reply-To: <520061@nixpkgs.nixlore.dev>
References: <520061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061#issuecomment-4468261615
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Thanks for the review. To clarify the intent: this is meant as a *guide*, not a *strict policy*

the PR description says "where the package maintainer needs to apply their own judgement" and includes an explicit escape hatch for immediate removal. But you're right that the actual text used to much imperative language that reads as a mandate. I'll rephrase to make the *guiding* nature more explicit.

On the technical points: I wasn't aware the tooling isn't there yet for the staged deprecation flow. 
The intent isn't to block on solving all of that before documenting anything, contributors currently just see "there is no policy" and slap in a `throw`, before even considering that it causes (sometimes headbanging) downstream breakages.

- I'll add a note acknowledging the current tooling limitations.
- I'll drop the release notes recommendation. 

Regarding the lib.warn suggestion for the no-replacement case. 
Would framing it as "once meta.problems or equivalent is available" be more acceptable, or would you rather leave that out entirely until the tooling exists? I really think we should work on making warnings possible, that's how we do deprecation in the module system and in lib as well. The pattern is well-established only pkgs is the outlier here.
