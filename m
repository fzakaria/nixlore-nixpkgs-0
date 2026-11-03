From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: We need to talk about haskellPackages...
Date: Tue, 03 Nov 2026 11:48:06 +0000
Message-ID: <582653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582653
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently finished my new nix profiler: https://github.com/numtide/iets/pull/322 that now reports thunks rather functions and made again the following the discovery in our nixpkgs code base (stock Plasma minus Plasma with `pandoc`/`ShellCheck` stubbed out, idle machine, `perf stat -e instructions:u`):

https://github.com/user-attachments/assets/948d42cc-fb6d-4362-a336-5ecee9d97d6f

A stock Plasma 6 desktop pulls `haskellPackages` into its evaluation through five derivations.  With Nix 2.36 that costs **9.5% of the evaluation's instructions**.

About 70% of that is `import hackage-packages.nix`, which is a 17 MB file with 19k packages, of which the system uses 325 (1.7%).

From the haskell ecosystem we mainly need these derivations:

| derivation | Haskell input |
|---|---|
| ~`rdma-core`~ | `pandoc` (man pages) |
| ~`tpm2-tools`~ | `pandoc` (man pages) |
| ~`nixos-firewall-tool`~ | `ShellCheck` |
| `pre-switch-checks` | `ShellCheck` |
| `unit-script-wpa_supplicant-start` | `ShellCheck` |

while 98% of all the other packages are unused in a normal NixOS system.

If we don't want to waste so much CPU on evaluating packages we never need there are two options (or both):

1. Split the set and import expressions
2. Keep core tools (it's just 2-3 really) of from the whole set

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582653
