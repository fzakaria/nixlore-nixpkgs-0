From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Wed, 01 Apr 2026 12:25:21 +0000
Message-ID: <505221.r4043776217@nixpkgs.nixlore.dev>
In-Reply-To: <505221@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#pullrequestreview-4043776217
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Initial question: Why not follow Stackage? We can just pin IHP to match for now. Updating to Stackage Nightly is planned.

Please split up the changes more, especially the updates are unreviewable.

- Package set bump should be separate and generated using `update-package-set.sh`. Better yet, wait for the next bump we do anyways if you're missing version since we won't merge this as is in order to not throw away the build progress we've already made.
- Relaxing the constraints and regenerating the package set should be separate (and with `--fast`) so it's reviewable. Also note that altering `stackage.yaml` is not enough since it'll be reverted automatically later.
- Can you confirm that Claude just runs the scripts and doesn't alter any content? The `Co-authored-by` seems suspicious.
