From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.10.1.1 -> 0.10.2
Date: Fri, 03 Oct 2025 08:47:12 +0000
Message-ID: <447722.c3364822620@nixpkgs.nixlore.dev>
In-Reply-To: <447722@nixpkgs.nixlore.dev>
References: <447722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447722#issuecomment-3364822620
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, options:

# Option 1: blake3 pin for Python 3.12 CPU builds:

```nix
# something like this (I've not tested it yet)
dependencies = [
  aioprometheus
  # Pin blake3 to 1.0.6 for Python 3.12 CPU builds
  # blake3 1.0.7 causes build failures - see https://github.com/NixOS/nixpkgs/pull/447722
  (if (cpuSupport && pythonOlder "3.13") then
    blake3.overrideAttrs (old: {
      version = "1.0.6";
      src = fetchPypi {
        pname = "blake3";
        version = "1.0.6";
        hash = "sha256-/Jhu3+7XSW024FMuUvwid3B95wSRfOH3T9yN3wMy0tY=";
      };
    })
  else
    blake3
  )
  cachetools
  cbor2
  # ... rest of deps ...
];
```

# Option 2: just mark Python 3.12 CPU builds as broken:

```nix
meta = {
  description = "High-throughput and memory-efficient inference and serving engine for LLMs";
  # ... existing meta ...
  broken = (cpuSupport && pythonOlder "3.13"); # blake3 1.0.7 incompatibility, see https://github.com/NixOS/nixpkgs/pull/447722
  badPlatforms = [
    "x86_64-darwin"
  ];
};
```

---

I'm leaning toward Option 2 (marking broken) since:
- The main goal here is Python 3.13 support for nixos-cuda Hydra, which works fine
- Python 3.12 CPU builds are a relatively niche configuration
- It's simpler and clearer about the limitation
- Can always revisit with the pin later if there's demand

Reverting the blake3 update globally would be wrong - that affects the entire ecosystem and blake3 1.0.7 is already in master. The pin would work but adds complexity for a configuration that might not have many users.

Will mark as broken for now and file an upstream issue with vLLM about the blake3 1.0.7 incompatibility with Python 3.12 CPU builds?
