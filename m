From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Mon, 05 Oct 2026 07:20:31 +0000
Message-ID: <540767.c5989935326@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#issuecomment-5989935326
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're overdue for a tree bump, let's return to this, bump the pkg set and merge it into r-updates.

> > Anything that has a "file LICENSE" gets converted to a null and then later interpreted as unfree @Kupac I know you have a manual solution here which could be integrated.
> 
> I've done something similar. I think "file LICENSE" as unfree is quite severe. Very often it's just copyright info in there. Bioc actually has is_FOSS field and restricts_use fields, which is hand curated, I reckon. I also parsed these on the R side, and write in json if present. But didn't get around to using it in the nix code.
> 
> What do you think? Can we use these to decide on free/nonfree license if spdx is not present? https://github.com/Kupac/nixpkgs/blob/1f4a9fd2c9b32c8828827dca199f31cb08dd8eee/pkgs/development/r-modules/generate-r-packages.R#L150-L163
> 
> PS: I also keep the spdx as a list even if it's just a single value. Makes it easier: lib.all isNull spdx would be sufficient

Maybe I'm conservative but it seems much better to tag a free license as unfree rather than the other way around. We should check how many packages don't have SPDX but do have BIOC FOSS fields.
