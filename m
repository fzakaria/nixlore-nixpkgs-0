From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: Flag mass rebuilds on staging-nixos
Date: Tue, 18 Aug 2026 21:25:58 +0000
Message-ID: <553786.rc3808048104@nixpkgs.nixlore.dev>
In-Reply-To: <553786.rc3800785876@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev> <553786.rc3800785876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786#discussion_r3808048104
X-GitHub-Login: mdaniels5757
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

We don't pin our node versions, I assume because actions/github-script uses whatever GitHub gives us (https://github.com/actions/github-script/blob/3a2844b7e9c422d3c10d287c895573f7108da1b3/action.yml#L39C4-L39C8; https://docs.github.com/en/actions/concepts/workflows-and-actions/custom-actions#javascript-actions).

I would make sure that we are installing npm packages from the package-lock file, at least. Probably cleaner to do that directly than `nix-shell --run` (which also accomplishes that).

Also:

```diff
       - name: Type-check and test
         run: |
-          cd ci/github-script
           nix-shell shell.nix --run 'npm run check && npm test'
+        working-directory: ci/github-script
```
