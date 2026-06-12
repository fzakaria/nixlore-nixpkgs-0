From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "rr: enable 32bit support"
Date: Fri, 12 Jun 2026 20:19:28 +0000
Message-ID: <531138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531138
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#486928

@aij reports:

```
$ nom build .#rr
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'rr-5.9.0'
         whose name attribute is located at /home/ivan/nixos/aij/unstable/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'NIX_HARDENING_ENABLE' of derivation 'rr-5.9.0'
         at /home/ivan/nixos/aij/unstable/pkgs/stdenv/generic/make-derivation.nix:762:11:
          761|
          762|           ${
             |           ^
          763|             if (hardeningDisable != [ ] || hardeningEnable != [ ] || isMusl) then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: i686 Linux package set can only be used with the x86 family.
┏━ 1 Errors: 
┃ error:
┃        … while calling the 'derivationStrict' builtin
┃          at «nix-internal»/derivation-internal.nix:37:12:
┃            36|
┃            37|   strict = derivationStrict drvAttrs;
┃              |            ^
┃            38|
┃ 
┃        … while evaluating derivation 'rr-5.9.0'
┃          whose name attribute is located at /home/ivan/nixos/aij/unstable/pkgs/stdenv/generic/make-derivation.nix:651:11
┃ 
┃        … while evaluating attribute 'NIX_HARDENING_ENABLE' of derivation 'rr-5.9.0'
┃          at /home/ivan/nixos/aij/unstable/pkgs/stdenv/generic/make-derivation.nix:762:11:
┃           761|
┃           762|           ${
┃              |           ^
┃           763|             if (hardeningDisable != [ ] || hardeningEnable != [ ] || isMusl) then
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃ 
┃        error: i686 Linux package set can only be used with the x86 family.
┣━━━                                                             
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 22:03:57 after 22s
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531138
base-commit: a180a3de6f0865e654612f23973fdb96951ade8f
