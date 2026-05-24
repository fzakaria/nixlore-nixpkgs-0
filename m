From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sun, 24 May 2026 17:04:25 +0000
Message-ID: <482821.rc3295010707@nixpkgs.nixlore.dev>
In-Reply-To: <482821.rc3177257480@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.rc3177257480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3295010707
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
> @@ -15,6 +15,16 @@
> [...]
>  * Use `hash` instead of `sha256`.
>  
> +* Add `signatureHash` to enable automatic cryptographic signature verification (optional) or pass `--with-signature` to the update script to populate it.
> +  For multi-platform extensions with per-system `hash` values, the update script fetches a `signatureHash` per platform and inserts it into each per-system block.
> +
> +  Signature verification runs only when the `vscode` package exposes `passthru.hasVsceSign = true`.
> +  Microsoft's build does; `vscodium` does not because it ships without the `vsce-sign` binary).
> +  Users who overlay `vscode = vscodium` or other variant without `vsce-sign` get verification automatically skipped.

I was essentially asking whether you could do an automatic built-time check for "is `vsce-sign` available" _without_ having the eval-time attribute `hasVsceSign`.

The advantage of the attribute is that you can error if the attribute is true but the exe is not available.
