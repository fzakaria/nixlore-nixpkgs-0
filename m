From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Sat, 06 Sep 2025 13:03:35 +0000
Message-ID: <426260.c3262112732@nixpkgs.nixlore.dev>
In-Reply-To: <426260@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#issuecomment-3262112732
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, sounds like we’re on the same page then. I’m still ambivalent about how much checking eval upgrade compatibility in CI makes sense, but pinning the previous Nixpkgs release seems like the way to go for it. That’s convenient, because I was avoiding dealing with the backports for the toml11 bump to the old versions 😅

So, then, the decisions around version support are just down to what doesn’t leave users out on the cold. I’d say that looks like:

* 2.91 should get security support until 25.05 goes EOL, as it is the default version there. However, it can be dropped from unstable, so backwards‐incompatible library bumps in unstable are not a concern for its maintenance.
* 2.90 and 2.92 seem irrelevant and can also be dropped per Lix maintainers’ desires.
* It would presumably be nice to keep around 2.93 around for a while even after 2.94 is out, to ease the transition, but shouldn’t affect CI either way.

In other words, I’d expect our minimum expectations to be “the default version on any given supported Nixpkgs releases is supported for security and critical bug fixes when used in the context of that Nixpkgs releases”.
