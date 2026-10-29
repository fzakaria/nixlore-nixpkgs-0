From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: fix pnpmDeps.hash
Date: Thu, 29 Oct 2026 10:36:48 +0000
Message-ID: <580341.c6494389594@nixpkgs.nixlore.dev>
In-Reply-To: <580341@nixpkgs.nixlore.dev>
References: <580341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580341#issuecomment-6494389594
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master (9caf824d4d80c4a4a6d70bbe93d8e9e5cd3cb2e3) I'm not getting any hash mismatches, just to be sure it isn't about my machine, I ran builds on the x86_64-linux, aarch64-linux and aarch64-darwin nix-community builders and all passed.

The `pnpmDeps`' main output (`pnpm-store.tar.zst`) with `fetcherVersion = 4` and `fetcherVersion = 5` are identical for me, the hash change is only coming from the `.fetcher-version` file that stores the number.
`fetcherVersion = 5` was created to fix a build failure, not a hash mistmatch. So (based on what we knew from that PR), there's no hash mismatch of `fetcherVersion = 4` that is fixed by switching to `fetcherVersion = 5`.

 @bengsparks can you please share your previous build output that we can't reproduce? Building `n8n.pnpmDeps` with your old hash is what I'm interested in:
```nix
    fetcherVersion = 4;
    hash = "sha256-kSv/8YxvwCFxrSRTqYHP+TAmDgu5OPbcwolHVIqCGDA=";
```
