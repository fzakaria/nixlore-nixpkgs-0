From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speechd: fix broken Generic Synth
Date: Fri, 02 Jan 2026 11:24:51 +0000
Message-ID: <475182.rc2657551117@nixpkgs.nixlore.dev>
In-Reply-To: <475182.patch.2844dcd1a540@nixpkgs.nixlore.dev>
References: <475182@nixpkgs.nixlore.dev> <475182.patch.2844dcd1a540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475182#discussion_r2657551117
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -53,6 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
>        # patch context
>        bindir = null;
>      })
> +    (fetchpatch {
> +      name = "use-binsh.patch";
> +      url = "https://github.com/brailcom/speechd/commit/66d5fe65cffd4c0ce9cfb4c6d292866ed8726999.diff";

`full_index=1` prevents GihHub from dynamically changing the length of short commit hashes and enhances patch FOD hash stability.

The patch FOD hash needs to be recalculated.

(If the changed package builds, we morally don't need another nixpkgs-review, as the patch is effectively the same.)

```suggestion
      url = "https://github.com/brailcom/speechd/commit/66d5fe65cffd4c0ce9cfb4c6d292866ed8726999.diff?full_index=1";
```
