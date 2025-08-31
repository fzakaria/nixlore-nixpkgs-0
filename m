From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: split secret provisioning into separate package
Date: Sun, 31 Aug 2025 16:11:38 +0000
Message-ID: <438921.rc2312529549@nixpkgs.nixlore.dev>
In-Reply-To: <438921.rc2312523510@nixpkgs.nixlore.dev>
References: <438921@nixpkgs.nixlore.dev> <438921.rc2312523510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438921#discussion_r2312529549
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidmWithSecretProvisioning/package.nix b/pkgs/by-name/ka/kanidmWithSecretProvisioning/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +# Please report any provisioning-related errors to
> +# https://github.com/oddlama/kanidm-provision/issues/ instead.
> +{
> +  kanidm,
> +  lib,
> +  nixosTests,
> +}:
> +kanidm.overrideAttrs (old: {

Well that hasn't been merged, so it doesn't apply yet. Most of the concerns motivating that change don't apply here, and this *isn't the same package* as kanidm. It's an unofficially patched version that is contrary to upstream's intent.

I'm not sure what the alternative is for kanidm. I can duplicate all the code into the separate package and it can drift. I can remove the patches completely and users can patch outside nixpkgs. But as a maintainer of kanidm I no longer think it's appropriate for them to be in the same package definition.
