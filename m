From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 15:01:00 +0000
Message-ID: <428076.c3113814493@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3113814493
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.18 as a baseline was what was previously discussed (with you and @Ma27, I believe?). It seems reasonable to me. I don’t know if we want to set a particular point version or not; I believe we’re on 2.3.bignumber because a bunch of things got backported specifically so they could be used in Nixpkgs.

It’s unfortunate that 2.18 is no longer in Nixpkgs so we can’t use it directly for eval checks, but since we check parsing against Lix already it seems sensible to me to use it for baseline eval checks too, and in any case having a CI baseline that gets security patches seems like a good idea. Maybe we can move `nixVersions.minimal` outside of `nixVersions` to solve the jurisdictional issues here and call it `nixForEvalBaseline` or something.

I know @flokli said he still considers 2.3 evaluation compatibility important the last time we talked about it on Matrix. That was before the vulnerabilities, though. If Tvix/Snix match 2.3, I suppose we could add those to CI? But IIRC they can’t evaluate all of Nixpkgs properly yet, so we might not want to make it load‐bearing. I could be wrong though.

The PR title is inaccurate.
