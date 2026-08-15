From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Sat, 15 Aug 2026 03:57:15 +0000
Message-ID: <550073.c5300416236@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#issuecomment-5300416236
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this locally with `nix-build ci -A eval.singleSystem` on an x86_64-linux system with 32GB memory. I can also reproduce it with just the first chunk (`nix-env -f /nix/store/84mi0wks11hjanfzbr1i4pgzfwfxn74b-source/ci/eval/chunk.nix --eval-system x86_64-linux --option restrict-eval true --option allow-import-from-derivation false --query --available --out-path --json --meta --show-trace --arg chunkSize 5000 --arg myChunk 0 --arg preEvalFile /nix/store/fyszp3939xava22ky8gh419dnf99wk0j-pre-eval/result.json --arg systems '[ "x86_64-linux" ]' --arg includeBroken false --argstr extraNixpkgsConfigJson {} -I /nix/store/84mi0wks11hjanfzbr1i4pgzfwfxn74b-source -I /nix/store/fyszp3939xava22ky8gh419dnf99wk0j-pre-eval/result.json`).

I don't think it's chunkSize, I think that it's the truly massive number of instantiations (258,000) that building even just `bonfire-ember` requires. `bonfire-social` requires an additional 372,000, and `bonfire-open_science` another 442,774.

The total number of instantiations required to build just those three packages is 1,100,126. For context, with chunkSize 5000, the entire 2nd chunk has 118,163 instantiations.
