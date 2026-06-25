From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix lsm loading order
Date: Thu, 25 Jun 2026 06:25:02 +0000
Message-ID: <533428.r4568396043@nixpkgs.nixlore.dev>
In-Reply-To: <533428@nixpkgs.nixlore.dev>
References: <533428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533428#pullrequestreview-4568396043
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I took the liberty of force-pushing your branch to clean up the commits.
- removed unrelated whitespace changes
- cleanly separated the changes between incus and apparmor into two distinct commits. We do not want to do changesets that contain a commit and basically an instant revert in the same PR. Instead, each subset of commits should be non-redundant and somewhat atomic.
- moved the incus changes before the apparmor changes in history to ensure the intermediate state isn't broken (useful if someone in the future bisects the incus test)

I didn't change any of the code, those changes look all sane to me

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
