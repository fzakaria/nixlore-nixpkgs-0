From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Tue, 18 Aug 2026 03:23:44 +0000
Message-ID: <553786.rc3800785876@nixpkgs.nixlore.dev>
In-Reply-To: <553786@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3800785876
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -92,6 +102,27 @@ jobs:
> [...]
> +            ci/supportedBranches.js
> +
> +      - uses: cachix/install-nix-action@630ae543ea3a38a9a4166f03376c02c50f408342 # v31.11.0
> +
> +      - name: Type-check and test
> +        run: |
> +          cd ci/github-script
> +          nix-shell shell.nix --run 'npm run check && npm test'

One thing I noticed is that other jobs that need node don't pin it with `ci/pinned.json`. I think it's an oversight, but maybe it's not? I couldn't find a reason not to pin it with Nix proper, hence `shell.nix` here.
