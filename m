From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 03 May 2026 18:40:40 +0000
Message-ID: <482821.rc3178580766@nixpkgs.nixlore.dev>
In-Reply-To: <482821.rc3177247573@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.rc3177247573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3178580766
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
> @@ -15,6 +15,16 @@
> [...]
> +  For multi-platform extensions with per-system `hash` values, the update script fetches a `signatureHash` per platform and inserts it into each per-system block.
> +
> +  Signature verification runs only when the `vscode` package exposes `passthru.hasVsceSign = true`.
> +  Microsoft's build does; `vscodium` does not because it ships without the `vsce-sign` binary).
> +  Users who overlay `vscode = vscodium` or other variant without `vsce-sign` get verification automatically skipped.
> +
> +  For per-extension opt-out set `allowMissingVsceSign = true` via `.override`: `(pkgs.vscode-extensions.publisher.extension.override { allowMissingVsceSign = true; })`.
> +  Extensions that wish to support this opt-out must accept `allowMissingVsceSign ? false` in their function signature and `inherit` it into `buildVscodeMarketplaceExtension`.

Using overrideAttrs now since this is purely meant to be a user facing configuration override.
