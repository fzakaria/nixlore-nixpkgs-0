From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sat, 02 May 2026 03:09:14 +0000
Message-ID: <482821.rc3175998076@nixpkgs.nixlore.dev>
In-Reply-To: <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev> <482821.patch.ad71265d353c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#discussion_r3175998076
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
> @@ -15,6 +18,24 @@
>  
>  * Use `hash` instead of `sha256`.
>  
> +* Add `signatureHash` to enable automatic cryptographic signature verification (optional) or pass `--with-signature` to the
> +  update script to populate it. For multi-platform extensions with per-system `hash` values, the update script fetches a\
> +  `signatureHash` per platform and inserts it into each per-system block. `mktplcRef` must surface it, e.g.
> +  `signatureHash = extInfo.signatureHash or "";` (tolerates the pre-populated state) or `inherit (extInfo) signatureHash;`
> +  once every per-system block has one.

Same
```suggestion
* Add `signatureHash` to enable automatic cryptographic signature verification (optional) or pass `--with-signature` to the update script to populate it.
  For multi-platform extensions with per-system `hash` values, the update script fetches a `signatureHash` per platform and inserts it into each per-system block. `mktplcRef` must surface it, e.g. `signatureHash = extInfo.signatureHash or "";` (tolerates the pre-populated state) or `inherit (extInfo) signatureHash;` once every per-system block has one.
```

Note, very long lines are often an indicator that the _sentence_ itself is too long and should be rephrased or restructured.
