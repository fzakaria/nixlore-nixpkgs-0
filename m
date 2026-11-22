From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: disallow references to check inputs
Date: Sun, 22 Nov 2026 16:02:54 +0000
Message-ID: <588399.c7081770832@nixpkgs.nixlore.dev>
In-Reply-To: <588399@nixpkgs.nixlore.dev>
References: <588399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588399#issuecomment-7081770832
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grimm and I brainstormed this a bit last week, and I had the following thoughts regarding the propagated input issue:
- If we start looking at propagated build inputs and friends, do we need to include the other variants (`depsBuildBuildPropagated` and friends) as well? My gut feeling says yes. In that case, the whole feature will unfortunately end up being rather convoluted and it might be too complicated to end up in make-derivation.
- In most cases, derivations will have (a lot) more dependencies in build inputs etc. than in check inputs. Yet, we'd have to build a list of those dependencies to subtract them from check inputs. I'm concerned about the possible impact to eval time.
- Perhaps we can get away not doing this? Effectively, we'd have to introduce a rule that any package in build inputs may not be repeated in check inputs. In Grimm's example, one could argue that A should simply pick up P in build inputs and drop it from check inputs.
