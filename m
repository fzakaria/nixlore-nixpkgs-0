From: "Noderyos" <Noderyos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdrpp: 1.1.0-unstable-2024-01-22 -> 1.2.1-unstable-2025-10-09
Date: Thu, 16 Oct 2025 10:49:59 +0000
Message-ID: <450737.c3410281654@nixpkgs.nixlore.dev>
In-Reply-To: <450737@nixpkgs.nixlore.dev>
References: <450737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450737#issuecomment-3410281654
X-GitHub-Login: Noderyos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, you updated git hash but forgot to change the nix hash, keeping old files instead of new ones,
which can be seen in particular during patchPhase, as `core/src/version.h` still contains `1.1.0`

```
substituteStream() in derivation sdrpp-1.2.1-unstable-2025-10-09: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'CMakeLists.txt')
substituteStream() in derivation sdrpp-1.2.1-unstable-2025-10-09: WARNING: pattern /usr/share doesn't match anything in file 'CMakeLists.txt'
substituteStream() in derivation sdrpp-1.2.1-unstable-2025-10-09: WARNING: pattern 1.2.1 doesn't match anything in file 'core/src/version.h'
```

You can also take a look at #420930
