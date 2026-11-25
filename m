From: "EntropyRoot" <EntropyRoot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vault: fix missing PATH separator in the Linux wrapper
Date: Wed, 25 Nov 2026 05:52:45 +0000
Message-ID: <592838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592838
X-GitHub-Login: EntropyRoot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

> `--prefix` was missing a separator

[#131883 (`vault-bin`)](https://github.com/NixOS/nixpkgs/pull/131883)

```diff
-      --prefix PATH ${
+      --prefix PATH : ${
```

## Things done

- [x] Built on `x86_64-linux`: `NIXPKGS_ALLOW_UNFREE=1 nix-build -A vault`
- [x] `./result/bin/vault --help` (exit 0, before and after)
- [x] `nixfmt --check pkgs/by-name/va/vault/package.nix`
- [x] `./ci/nixpkgs-vet.sh master`

```
before actual PATH in Vault process: /probe
after actual PATH in Vault process: /nix/store/f0jgqrblv8pzpqgi4ixr4wjm4dz2k9kc-gawk-5.4.1/bin:/nix/store/ddldjyi99ad1ya9c5vjwhahaxpqjdblp-glibc-2.44-57-bin/bin:/probe
```

Assisted-by: OpenAI Codex (GPT-6)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592838
base-commit: 0f05b602eed046fed4621ad506b8ebb74b347c44
