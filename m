From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 17:09:12 +0000
Message-ID: <428076.c3114224207@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3114224207
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we just compare minimum vs latest, then:
> 
> * If we check only latest in Nixpkgs, we risk using features that older versions don't understand.
> * If we check only minimum in Nixpkgs, we can still rely on both Nix and Lix having a strong incentive to be able to evaluate older code.

I think we can expect newer versions to generally have better performance, though, which is important for CI. (Though I know both Nix and Lix have had regressions on this front, but I believe the recent trend is upwards for both.)

> My current gut feel is going towards: We should define both a minimum Nix and a minimum Lix version and test against both of these. But only these, not stable or latest - that would use too many resources.

I feel like we should certainly test against default, right? Default is what we actually ship. Non‐default latest versions are less relevant by any metric.
