From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Rephrase doc-comment of 'legacyPackages'
Date: Wed, 14 Oct 2026 12:50:23 +0000
Message-ID: <565820.rc4270971117@nixpkgs.nixlore.dev>
In-Reply-To: <565820.patch.dc2eef0b0d34@nixpkgs.nixlore.dev>
References: <565820@nixpkgs.nixlore.dev> <565820.patch.dc2eef0b0d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565820#discussion_r4270971117
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -207,14 +207,27 @@
> [...]
> +           `outputs.packages` flake attribute must follow the schema of
> +           `packages.<system>.<name>`. The `<name>` portion allows no further
> +           nesting, so tree structures would require flattening. See also
> +           <https://github.com/NixOS/nix/commit/3488fa7c6cef487d3f9501e89894f9e632e678db>
> +
> +        Even if stalling the CLI output during `nix flake show nixpkgs` were
> +        acceptable, evaluating the nested `legacyPackages` is slow.
>          The reason why finding the tree structure of `legacyPackages` is slow,

I read the PR description and went to come look for the part that is confusing, but all of the original text that was deleted makes perfect sense to me — although your new text reads better anyway.

To me, the part that does not make sense (or at least where the train of thought seems incoherent), is *this* line, which this PR doesn't touch, where the original text jumps from talking about keeping the CLI fast by moving it into `legacyPackages`, to suddenly talking about why evaluating `legacyPackages` is (would be) slow. It appears as if this is given as part of the reason why it's split out, but it's actually a reason for why evaluating a tree structure is slow, therefore being a reason for why the output is *omitted* (because you can still output both even if they are separate structures) — which *then* is another reason for why it's split out.

So, I'd suggest rewriting the whole structure, not just the middle bit.
