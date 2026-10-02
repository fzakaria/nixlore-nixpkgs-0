From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Fri, 02 Oct 2026 12:19:53 +0000
Message-ID: <566223.c5952205147@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5952205147
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae @ferris-qq this PR now also carries a verifier and a short doc.

`maintainers/scripts/nvidia-source-hashes/verify.sh` walks `linuxPackages.nvidiaPackages`, picks up every component with a fixed-output `.src`, and builds one salted, single-URL derivation per URL, so each link is fetched and compared against the hash nixpkgs declares on its own. A normal build stops at the first URL that works, so a hash that matches only the GitHub archive or only the NVIDIA tarball stays unnoticed. Platform specific sources are evaluated for each supported platform and their URL and hash are transplanted onto the host derivation, which covers the 32-bit and aarch64 hashes without a builder for them. `--prefetch` prints the hash a URL currently serves, for version bumps.

`pkgs/os-specific/linux/nvidia-x11/README.md` covers adding and updating a driver, obtaining and checking hashes, and calling `mkDriver` with a version that is not in nixpkgs.

The script found a real problem on my refactor branch (#519313). The utility split there moves `settings.nix` and `persistenced.nix` from `sha256 = ...` to `hash = ...`, while `legacy_340` still carries nix32 hashes:

```
error: hash '1ax4xn3nmxg1y6immq933cqzw6cj04x93saiasdc0kjlv0pvvnkn' does not include a type, nor is the type otherwise known from context
```

The same tree evaluates fine on this branch, so the split introduced it. I converted `legacy_340`'s four hashes to SRI there.

AI disclosure: this comment was written with assistance from omp (DeepSeek V4.1 Flash).
