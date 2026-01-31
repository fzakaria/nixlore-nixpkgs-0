From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: silent eval failures in staging for all architectures
Date: Sat, 31 Jan 2026 21:48:14 +0000
Message-ID: <485598.c3829423938@nixpkgs.nixlore.dev>
In-Reply-To: <485598@nixpkgs.nixlore.dev>
References: <485598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485598#issuecomment-3829423938
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a failure at all; the repeated "required system or feature not available" errors are because `--max-jobs 0` is provided to `nix-build`, and whatever is being requested is not present in the cache.

The code printed to the log (lines 1-19 of https://github.com/NixOS/nixpkgs/actions/runs/21340795910/job/61419835521#step:8:1) also includes some further explanation:

```
  TARGET_DRV=$(nix-instantiate nixpkgs/trusted/ci --arg nixpkgs ./nixpkgs/trusted-pinned -A eval.singleSystem \
    --argstr evalSystem "$MATRIX_SYSTEM" \
    --arg chunkSize 8000 \
    --argstr nixPath "nixVersions.latest")
  
  # Try to fetch this from Cachix a few times, for up to 30 seconds. This avoids running Eval
  # twice in the Merge Queue, when a later item finishes Eval at the merge commit earlier.
  for _i in {1..6}; do
    # Using --max-jobs 0 will cause nix-build to fail if this can't be substituted from cachix.
    if nix-build "$TARGET_DRV" --max-jobs 0; then
      break
    fi
    sleep 5
  done
  
  # Either fetches from Cachix or runs Eval itself. The fallback is required
  # for pull requests into wip-branches without merge queue.
  nix-build "$TARGET_DRV" --out-link target
```

See also NixOS/nix#14883 for the error message.
