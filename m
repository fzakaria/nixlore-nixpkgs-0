From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noiz2sa: init at 0.52
Date: Fri, 12 Jun 2026 07:58:20 +0000
Message-ID: <526632.rc3401667450@nixpkgs.nixlore.dev>
In-Reply-To: <526632.patch.f7f750bb012d@nixpkgs.nixlore.dev>
References: <526632@nixpkgs.nixlore.dev> <526632.patch.f7f750bb012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526632#discussion_r3401667450
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noiz2sa/package.nix b/pkgs/by-name/no/noiz2sa/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  debianPatch =
> +    patchname: sha256:
> +    fetchpatch {
> +      name = "${patchname}.patch";
> +      url = "https://sources.debian.org/data/main/n/noiz2sa/${debianVersion}/debian/patches/${patchname}.patch";
> +      inherit sha256;
> +    };
> +in

To be consistent I would either put the second patch also in a let in block or the first one in the patch array (I personally think it's cleaner).

If you do the second way. Use hash instead of sha256 and to inherit it
```
inherit (finalAttrs) hash;
```
