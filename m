From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: closureInfo should set allowSubstitutes = false to prevent NAR hash mismatches
Date: Fri, 17 Jul 2026 01:47:24 +0000
Message-ID: <542776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542776
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider the case where a derivation has non-deterministic output.

If a builder uses `closureInfo` on this output, it will store the expected NAR hash. If the `closureInfo` result is then uploaded to the binary cache and used by _another_ builder with a different copy of the non-deterministic derivation output, the expected hash won't match what's on disk.

[closureInfo](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/closure-info.nix) should set `allowSubstitutes = false` to ensure that it's always built to match what's in the local Nix store.

CC the last two contributors, as there are no formal maintainers that I can see:

@philiptaron @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542776
