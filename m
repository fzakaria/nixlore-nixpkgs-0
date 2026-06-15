From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Mon, 15 Jun 2026 16:03:37 +0000
Message-ID: <520174.rc3414862281@nixpkgs.nixlore.dev>
In-Reply-To: <520174.patch.bbad0fcf206f@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev> <520174.patch.bbad0fcf206f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#discussion_r3414862281
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta-types.nix b/lib/meta-types.nix
> @@ -1,6 +1,7 @@
>  { lib }:
>  # Simple internal type checks for meta.
> -# This file is not a stable interface and may be changed arbitrarily.
> +# This file is only intended for internal nixpkgs use. It is not a stable
> +# interface and may be changed arbitrarily.

These kinda top-level file comments, and comments immediately before functions, fall into a bit of a grey-area between comments and docs. Maybe we could call them _internal_ docs?

While [one-sentence-per-line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line) only applies _strictly_ to markdown docs & nixdoc-`/**`-comments, the principle behind the rule often applies to other doc-like text, such as these comments.

**Completely optional**, but I personally think this flows better and is more reviewable as:

```suggestion
# This file is only intended for internal nixpkgs use.
# It is not a stable interface and may be changed arbitrarily.
```
