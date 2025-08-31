From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: split secret provisioning into separate package
Date: Sun, 31 Aug 2025 16:24:12 +0000
Message-ID: <438921.rc2312537896@nixpkgs.nixlore.dev>
In-Reply-To: <438921.rc2312523510@nixpkgs.nixlore.dev>
References: <438921@nixpkgs.nixlore.dev> <438921.rc2312523510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438921#discussion_r2312537896
X-GitHub-Login: emilylange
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

If you would like to split `kanidm` from `kanidmWithSecretProvisioning`, then you should duplicate all the code.

Think about it that way: You don't appear to want to be involved in `kanidmWithSecretProvisioning` anymore. But whenever you bump `kanidm`, there is a high change you regress `kanidmWithSecretProvisioning`. For example a patch may no longer apply and needs some work. By properly decoupling and duplicating all of this, you are able to move `kanidm` truly independently of `kanidmWithSecretProvisioning`.

If you do want to keep them tied together, but maybe just a bit less than it was up until now, then you would establish a proper internal `.override` interface, which also doubles as a sort of contract between `kanidm` and `kanidmWithSecretProvisioning`.
