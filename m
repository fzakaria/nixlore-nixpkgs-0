From: "ejiektpobehuk" <ejiektpobehuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: fix deps fetch by pinning go and providing hashes
Date: Mon, 04 May 2026 17:48:27 +0000
Message-ID: <512623.c4373200425@nixpkgs.nixlore.dev>
In-Reply-To: <512623@nixpkgs.nixlore.dev>
References: <512623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512623#issuecomment-4373200425
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't managed to get my hands on a proper `aarch64-linux` machine =\

Good news, I think we've been sitting on an easy solution.

The current CI failure is a hash format error, which short-circuits before the fetcher runs. If we swap the placeholder for `"sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="` or `lib.fakeHash`,
Nix should accept the format, run the fetch on aarch64, and fail with a hash mismatch — printing the real hash in the CI log.

```nix
aarch64-linux = lib.fakeHash;
```

Then we just copy the `got:` value from the next CI run.
