From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Orin Jetsons with JetPack 7 use SBSA packages, but Nixpkgs does not allow this
Date: Fri, 12 Jun 2026 05:17:15 +0000
Message-ID: <530931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530931
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With JetPack 7.2, the Jetson Orin series is supported. This means that the CUDA 13 SBSA packages can be used with compute capability 8.7.

There are measures in place to prevent this from working in Nixpkgs, though.

Notably:
- `getRedistSystem` [maps compute capability > 10.1 to SBSA](https://github.com/NixOS/nixpkgs/blob/173d0ad7a974f8543a9ab01d2271b2e290341b33/pkgs/development/cuda-modules/_cuda/lib/redist.nix#L191-L202) (this should probably be based on `isJetson` and CUDA 13+ instead)
- `backendStdenv` [has an assertion on the above behaviour](https://github.com/NixOS/nixpkgs/blob/173d0ad7a974f8543a9ab01d2271b2e290341b33/pkgs/development/cuda-modules/backendStdenv/default.nix#L176-L182), but this is also no longer accurate
- `backendStdenv` [does not allow mixing pre and post-Thor compute capabilities](https://github.com/NixOS/nixpkgs/blob/173d0ad7a974f8543a9ab01d2271b2e290341b33/pkgs/development/cuda-modules/backendStdenv/default.nix#L167-L175), but this is now possible for Orin and Thor on CUDA 13

There may also be other places where such assumptions are made that I haven't found yet.

Resolved by https://github.com/NixOS/nixpkgs/pull/528562.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530931
