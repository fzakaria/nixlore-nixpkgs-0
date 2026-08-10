From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Mon, 10 Aug 2026 10:15:32 +0000
Message-ID: <550073.c5238841043@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#issuecomment-5238841043
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs' CI currently fails with:

> Available memory: 199 MiB, free swap: 0 MiB
> Available memory: 125 MiB, free swap: 26 MiB
> Command terminated by signal 9
> Chunk 00 on x86_64-linux done [14841388KB max resident, 9m 3.03ss elapsed] nix-env -f /nix/store/lp7qkig63sswn7ir79pv24hvydn12x9k-source/ci/eval/chunk.nix --eval-system x86_64-linux --option restrict-eval true --option allow-import-from-derivation false --query --available --out-path --json --meta --show-trace --arg chunkSize 8000 --arg myChunk 00 --arg preEvalFile /nix/store/8369g2kx4zmlx48n8kzrsr5mxy8nwj8s-pre-eval/result.json --arg systems [ "x86_64-linux" ] --arg includeBroken false --argstr extraNixpkgsConfigJson {} -I /nix/store/lp7qkig63sswn7ir79pv24hvydn12x9k-source -I /nix/store/8369g2kx4zmlx48n8kzrsr5mxy8nwj8s-pre-eval/result.json
> Evaluation failed with exit code 9
> Terminated                 seq -w 0 "$seq_end" | xargs -I{} -P"$cores" /nix/store/r465gbnksni9n1wv69inqcmipl507l90-single-chunk "$chunkSize" {} "$evalSystem" "$chunkOutputDir" "$preEvalFile"

But I have no problem running this locally:
```console
nix-build ci --arg nixpkgs "$PWD" -A eval.singleSystem --argstr evalSystem x86_64-linux --arg chunkSize 8000 --argstr nixPath nixVersions.latest --out-link merged
```

Could it be that chunkSize is too high? Here's what in CI's log:

>  nix-build nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A eval.singleSystem \
>    --argstr evalSystem "$MATRIX_SYSTEM" \
>    --arg chunkSize 8000 \
>    --argstr nixPath "$MATRIX_VERSION" \
>    --out-link merged
>  \# If it uses too much memory, slightly decrease chunkSize.
>  \# Note: Keep the same further down in sync!
