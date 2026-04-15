From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Wed, 15 Apr 2026 16:15:03 +0000
Message-ID: <482821.c4253656606@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4253656606
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add a manual bypass for Darwin Sandbox enabled to skip signature verification since the keychain is not available. VSCodium and others that do not have vsce-sign will now automatically skip any signature verification as well. 

### There are important notes added to the README related to extensions that use this signature verification. All should be able to without any negative impacts as long as it is configured properly.

* Add `signatureHash` to enable cryptographic signature verification (optional). Use `--with-signature` flag with the update
  script to fetch it automatically. For multi-platform extensions with per-system `hash` values, the update script fetches a
  `signatureHash` per platform and inserts it into each per-system block. `mktplcRef` must surface it,
  e.g. `signatureHash = extInfo.signatureHash or "";` (tolerates the pre-populated state) or `inherit (extInfo) signatureHash;`
  once every per-system block has one.

  Signature verification runs only when the `vscode` package exposes `passthru.hasVsceSign = true` (Microsoft's build does;
  `vscodium` does not because it ships without the `vsce-sign` binary). Users who overlay `vscode = vscodium` — or any other
  variant without `vsce-sign` — get verification automatically skipped for all signed extensions.

  For per-extension opt-out (e.g., under Darwin's strict sandbox where the verifier cannot access the system keychain),
  set `allowMissingVsceSign = true` via `.override`:
  ```nix
  (pkgs.vscode-extensions.publisher.extension.override { allowMissingVsceSign = true; })
  ```
  Extensions that wish to support this opt-out must accept `allowMissingVsceSign ? false` in their function signature and
  `inherit` it into `buildVscodeMarketplaceExtension`.
