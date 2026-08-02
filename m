From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: unstable-2025-11-14 -> 7.0.0
Date: Sun, 02 Aug 2026 13:06:01 +0000
Message-ID: <546860.rc3699109784@nixpkgs.nixlore.dev>
In-Reply-To: <546860.rc3698904086@nixpkgs.nixlore.dev>
References: <546860@nixpkgs.nixlore.dev> <546860.rc3698904086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546860#discussion_r3699109784
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
> @@ -160,7 +165,63 @@ let
> [...]
> +            )
> +            [ -n "$vcRev" ] || { echo "failed to extract LLVMGenXIntrinsics_GIT_TAG" >&2; exit 1; }
> +
> +            if ! grep -q "rev = \"$vcRev\";" "$nixFile"; then
> +              vcHash=$(nix-prefetch-github intel vc-intrinsics --rev "$vcRev" | jq -r .hash)
> +              sed -i \
> +                -e "s|rev = \"[^\"]*\";|rev = \"$vcRev\";|" \
> +                -e "s|sha256 = \"[^\"]*\";|sha256 = \"$vcHash\";|" \

oh, yeah, good point

migrated it to hash and made it match the old hash (and rev for that matter).
for that purpose, `vc-instrinsics-src` is now exposed in `passthru`.

also extracted the script to it's own file as it's getting a little long now
