From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uradvd: clean up .git in src
Date: Tue, 08 Dec 2026 13:02:49 +0000
Message-ID: <596033.rc4841147435@nixpkgs.nixlore.dev>
In-Reply-To: <596033.patch.1a149ace593b@nixpkgs.nixlore.dev>
References: <596033@nixpkgs.nixlore.dev> <596033.patch.1a149ace593b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596033#discussion_r4841147435
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
> @@ -2,26 +2,40 @@
> [...]
> +    postCheckout = ''
> +      count="$(git -C "$out" rev-list --count HEAD)"
> +      shortrev="$(git -C "$out" rev-parse --short=8 HEAD)"
> +      computed_version=r"$count"-"$shortrev"
> +      printf 'found: %s\n' "$computed_version" >&2
> +      printf 'expected: %s\n' ${lib.escapeShellArg finalAttrs.version} >&2
> +      if [[ "$computed_version" != ${lib.escapeShellArg finalAttrs.version} ]]; then
> +          echo 'unexpected version mismatch'

It's a clever behavior check as `nix-prefetch-git` used to fetch multiple tags when `deepClone = true`.
Still, should we keep this check given that `nix-prefetch-git` now only fetches the specified `tag`?

In addition, what is the expected way to handle an unstable version bump?

My proposed solution on the `fetchgit`side is to
1. Add flags to `nix-prefetch-git` to fetch extra specified tags.
2. Teach `fetchgit` to handle the existence of both `rev` and `tag`, treating `tag` as an extra tag to fetch in such a scenario.

These are included in PR #466743
- PR #466743
