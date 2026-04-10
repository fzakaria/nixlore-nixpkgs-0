From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptools: fix WHEEL file reproducibility by hardcoding version
Date: Fri, 10 Apr 2026 03:28:44 +0000
Message-ID: <463384.c4219992051@nixpkgs.nixlore.dev>
In-Reply-To: <463384@nixpkgs.nixlore.dev>
References: <463384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463384#issuecomment-4219992051
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setuptools/version.py` queries installed package metadata at runtime via `metadata.version('setuptools')`. When setuptools builds its own wheel, this version gets embedded in the `Generator:` field of the WHEEL file. Depending on build environment state, the metadata query can return different results between builds e.g. `setuptools (80.9.0.post0)` vs. `setuptools (1.0)` which changes the hash.

You can reproduce it like this:

```
nix-build -A python3Packages.setuptools && nix-build -A python3Packages.setuptools --check --keep-failed
```

This fails with `error: derivation '...' may not be deterministic`. Diffoscope shows:

```
 Wheel-Version: 1.0
-Generator: setuptools (80.9.0.post0)
+Generator: setuptools (1.0)
 Root-Is-Purelib: true
 Tag: py3-none-any
```

The patch replaces the runtime metadata query in `version.py` with a hardcoded version string substituted at build time, so the Generator field is always deterministic.
